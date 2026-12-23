az login
az account show -o table


$rg = "rg-ai103-mcp-demo"
$location = "centralindia"
$plan = "asp-ai103-mcp-demo"
$app = "ai103-mcp-$(Get-Random)"


az group create `
    --name $rg `
    --location $location


az appservice plan create `
    --name $plan `
    --resource-group $rg `
    --is-linux `
    --sku B1  
    
    
az webapp create `
    --name $app `
    --resource-group $rg `
    --plan $plan `
    --runtime "PYTHON:3.13"


az webapp config appsettings set `
    --name $app `
    --resource-group $rg `
    --settings SCM_DO_BUILD_DURING_DEPLOYMENT=true


az webapp update `
    --name $app `
    --resource-group $rg `
    --https-only true

az webapp config set `
    --name $app `
    --resource-group $rg `
    --startup-file "python server-http.py"


Compress-Archive `
    -Path .\server-http.py,.\requirements.txt `
    -DestinationPath .\server-deploy.zip `
    -Force  
    
az webapp deploy `
    --name $app `
    --resource-group $rg `
    --src-path .\server-deploy.zip `
    --type zip