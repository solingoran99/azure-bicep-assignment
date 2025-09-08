targetScope = 'resourceGroup'

param baseName string
param environment string
param location string
param tags object
param planSkuName string
param httpsOnly bool = true

var planName = 'asp-${baseName}-${environment}'
var webName  = 'web-${baseName}-${environment}'

resource plan 'Microsoft.Web/serverfarms@2022-09-01' = {
  name: planName
  location: location
  sku: {
    name: planSkuName
    capacity: 1
  }
  tags: tags
}

resource site 'Microsoft.Web/sites@2022-09-01' = {
  name: webName
  location: location
  tags: tags
  properties: {
    serverFarmId: plan.id
    httpsOnly: httpsOnly
  }
}

output webAppName string = site.name
output webAppUrl  string = 'https://${site.name}.azurewebsites.net'

