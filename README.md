# Azure Infrastructure Deployment with Bicep

This project uses Bicep and Azure CLI to deploy 3 environments into my personal resource group `RG-solingoran`:

- Dev
- Test
- Prod

Each environment creates:
- 1 Storage Account
- 1 App Service Plan
- 1 Web App

## Tags
All resources include these tags:
- owner: solin.goran.yusuf.rasid@IThogskolan.onmicrosoft.com
- environment: dev/test/prod
- costCenter: training

## Deployments

Make sure you are logged in:
```
az login
az account show
```

Then deploy each environment like this:

### Dev
```
az deployment group create ^
  --resource-group RG-solingoran ^
  --template-file ./src/main.bicep ^
  --parameters @parameters/dev.json
```

### Test
```
az deployment group create ^
  --resource-group RG-solingoran ^
  --template-file ./src/main.bicep ^
  --parameters @parameters/test.json
```

### Prod
```
az deployment group create ^
  --resource-group RG-solingoran ^
  --template-file ./src/main.bicep ^
  --parameters @parameters/prod.json
```

## Web App URLs

- Dev: https://web-solin-dev.azurewebsites.net
- Test: https://web-solin-test.azurewebsites.net
- Prod: https://web-solin-prod.azurewebsites.net
