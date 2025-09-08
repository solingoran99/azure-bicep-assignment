targetScope = 'resourceGroup'

param baseName string
param environment string // dev | test | prod
param location string
param owner string
param costCenter string
param storageSku string     
param appServicePlanSku string // B1 (dev/test)  S1 (prod)

var tags = {
  owner: owner
  environment: environment
  costCenter: costCenter
}

module storage '../modules/storage.bicep' = {
  name: 'storage-${environment}'
  params: {
    baseName: baseName
    environment: environment
    location: location
    tags: tags
    skuName: storageSku
    kind: 'StorageV2'
  }
}

module app '../modules/appservice.bicep' = {
  name: 'app-${environment}'
  params: {
    baseName: baseName
    environment: environment
    location: location
    tags: tags
    planSkuName: appServicePlanSku
    httpsOnly: true
  }
}

output webAppUrl string = app.outputs.webAppUrl
