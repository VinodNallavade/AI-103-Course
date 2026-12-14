$rg = "rg-foundry-prod"
$location = "eastus2"
$accountName = "foundry-acct-$(Get-Random -Maximum 9999)" # Must be globally unique
$projectName = "my-first-project"
$apiVersion = "2025-06-01"

# 2. Ensure Resource Group Exists
New-AzResourceGroup -Name $rg -Location $location -Force


$account = New-AzResource `
  -ResourceGroupName $rg `
  -ResourceType "Microsoft.CognitiveServices/accounts" `
  -Name $accountName `
  -Location $location `
  -Kind "AIServices" `
  -Sku @{ name = "S0" } `
  -PropertyObject @{
      allowProjectManagement = $true
      customSubDomainName    = $accountName

  } `
  -ApiVersion $apiVersion `
  -Force

# 4. Deploy the Foundry Project under the Parent Resource
$apiVersion = "2025-06-01"

New-AzResource `
    -ResourceGroupName $rg `
    -ResourceType "Microsoft.CognitiveServices/accounts/projects" `
    -Name "$accountName/$projectName" `
    -PropertyObject @{
        location = $location
        identity = @{
            type = "SystemAssigned"
        }
        properties = @{
            displayName = "My First Foundry Project"
            description = "Deployed via New-AzResource"
        }
    } `
    -IsFullObject `
    -ApiVersion $apiVersion `
    -Force