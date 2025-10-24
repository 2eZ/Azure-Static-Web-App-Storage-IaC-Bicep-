param location string = resourceGroup().location
param storageName string = uniqueString(resourceGroup().id)

resource storage 'Microsoft.Storage/storageAccounts@2022-09-01' = {
  name: storageName
  location: location
  kind: 'StorageV2'
  sku: {
    name: 'Standard_LRS'
  }
  properties: {
    accessTier: 'Hot'
  }
}

resource staticWebApp 'Microsoft.Web/staticSites@2022-09-01' = {
  name: 'zeeshan-staticwebapp'
  location: location
  sku: {
    name: 'Free'
    tier: 'Free'
  }
  properties: {
    repositoryUrl: 'https://github.com/2eZ/Azure-Static-Web-App-Storage-IaC-Bicep-'
    branch: 'main'
  }
}

output storageEndpoint string = storage.properties.primaryEndpoints.web
