targetScope = 'resourceGroup'

@description('Name of the Bot Service')
param botName string

@description('Display name of the bot')
param displayName string

@description('Microsoft App ID (agentIdentityBlueprintId from the Application)')
param msaAppId string

@description('Endpoint URL for the bot')
param endpoint string

@description('SKU of the Bot Service')
param botServiceSku string = 'F0'

// Bot Service resource
resource botService 'Microsoft.BotService/botServices@2022-09-15' = {
  name: botName
  kind: 'azurebot'
  location: 'global'
  sku: {
    name: botServiceSku
  }
  properties: {
    displayName: displayName
    endpoint: endpoint
    msaAppId: msaAppId
    msaAppTenantId: tenant().tenantId
    msaAppType: 'SingleTenant'
  }
}

// Connect the bot service to Microsoft Teams
resource botServiceMsTeamsChannel 'Microsoft.BotService/botServices/channels@2021-03-01' = {
  parent: botService
  location: 'global'
  name: 'MsTeamsChannel'
  properties: {
    channelName: 'MsTeamsChannel'
  }
}
