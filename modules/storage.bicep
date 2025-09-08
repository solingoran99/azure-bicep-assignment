targetScope = 'resourceGroup'

param baseName string
param environment string
param location string
param tags object
param skuName string
param kind string

var storageName = toLower('st${baseName}${environment}${uniqueString(subscription().subscriptionId, baseName, environment)}')

resource sa 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageName
  location: location
  sku: {
    name: skuName
  }
  kind: kind
  tags: tags
  properties: {
    minimumTlsVersion: 'TLS1_2'
    allowBlobPublicAccess: false
  }
}

output storageAccountName string = sa.name
