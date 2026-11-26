# Módulo PowerShell para Azure DevOps REST API — Skill Victor
# Configuração segura via variável de ambiente AZURE_DEVOPS_PAT

if (-not $env:AZURE_DEVOPS_PAT) {
    # Tenta carregar do arquivo .env caso exista localmente
    $envFile = Join-Path (Split-Path $PSScriptRoot -Parent) ".env"
    if (Test-Path $envFile) {
        Get-Content $envFile | ForEach-Object {
            if ($_ -match '^\s*AZURE_DEVOPS_PAT\s*=\s*(.+)$') {
                $env:AZURE_DEVOPS_PAT = $matches[1].Trim()
            }
        }
    }
}

$script:AzurePAT = $env:AZURE_DEVOPS_PAT
$script:AzureOrg = 'izzyway'
$script:AzureProject = 'ERP'
$script:BaseUri = "https://dev.azure.com/$script:AzureOrg/$script:AzureProject/_apis"

function Test-AzureAuth {
    if (-not $script:AzurePAT) {
        Write-Warning "ATENÇÃO: A variável de ambiente AZURE_DEVOPS_PAT não está configurada."
        Write-Warning "Defina com: `$env:AZURE_DEVOPS_PAT = '<SEU_PAT>' ou crie um arquivo .env na raiz."
        return $false
    }
    return $true
}

function Get-AzureHeaders {
    Test-AzureAuth | Out-Null
    $b64 = [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes(":$script:AzurePAT"))
    return @{
        Authorization = "Basic $b64"
        "Content-Type" = "application/json"
    }
}

function Get-AzurePatchHeaders {
    Test-AzureAuth | Out-Null
    $b64 = [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes(":$script:AzurePAT"))
    return @{
        Authorization = "Basic $b64"
        "Content-Type" = "application/json-patch+json"
    }
}

function Get-AzureWorkItem {
    param([Parameter(Mandatory=$true)][int]$Id)
    $uri = "$script:BaseUri/wit/workitems/$Id`?`$expand=all&api-version=7.1"
    return Invoke-RestMethod -Uri $uri -Method Get -Headers (Get-AzureHeaders)
}

function Add-AzureComment {
    param(
        [Parameter(Mandatory=$true)][int]$Id,
        [Parameter(Mandatory=$true)][string]$Text
    )
    $uri = "$script:BaseUri/wit/workItems/$Id/comments?api-version=7.1-preview.3"
    $body = @{ text = $Text } | ConvertTo-Json -Depth 5
    return Invoke-RestMethod -Uri $uri -Method Post -Headers (Get-AzureHeaders) -Body ([Text.Encoding]::UTF8.GetBytes($body))
}

function Set-AzureWorkItemState {
    param(
        [Parameter(Mandatory=$true)][int]$Id,
        [Parameter(Mandatory=$true)][string]$State,
        [string]$BoardColumn
    )
    $uri = "$script:BaseUri/wit/workitems/$Id`?api-version=7.1"
    $ops = @(
        @{
            op = "add"
            path = "/fields/System.State"
            value = $State
        }
    )
    if ($BoardColumn) {
        $ops += @{
            op = "add"
            path = "/fields/System.BoardColumn"
            value = $BoardColumn
        }
    }
    $body = $ops | ConvertTo-Json -Depth 5
    return Invoke-RestMethod -Uri $uri -Method Patch -Headers (Get-AzurePatchHeaders) -Body ([Text.Encoding]::UTF8.GetBytes($body))
}

function Upload-AzureAttachment {
    param(
        [Parameter(Mandatory=$true)][int]$Id,
        [Parameter(Mandatory=$true)][string]$FilePath
    )
    $fileName = [System.IO.Path]::GetFileName($FilePath)
    $b64 = [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes(":$script:AzurePAT"))
    $uploadUri = "$script:BaseUri/wit/attachments?fileName=$fileName&api-version=7.1"
    
    $headers = @{
        Authorization = "Basic $b64"
        "Content-Type" = "application/octet-stream"
    }
    $bytes = [System.IO.File]::ReadAllBytes($FilePath)
    $uploadRes = Invoke-RestMethod -Uri $uploadUri -Method Post -Headers $headers -Body $bytes
    
    # Link attachment to work item garantindo formato de array JSON [ ... ]
    $patchUri = "$script:BaseUri/wit/workitems/$Id`?api-version=7.1"
    $patchOp = @{
        op = "add"
        path = "/relations/-"
        value = @{
            rel = "AttachedFile"
            url = $uploadRes.url
            attributes = @{
                comment = "Evidência: $fileName"
            }
        }
    }
    $body = "[" + ($patchOp | ConvertTo-Json -Depth 5) + "]"
    return Invoke-RestMethod -Uri $patchUri -Method Patch -Headers (Get-AzurePatchHeaders) -Body ([Text.Encoding]::UTF8.GetBytes($body))
}

Export-ModuleMember -Function Get-AzureWorkItem, Add-AzureComment, Set-AzureWorkItemState, Upload-AzureAttachment, Test-AzureAuth
