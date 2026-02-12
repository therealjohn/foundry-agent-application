targetScope = 'resourceGroup'

@description('AI Services account name')
param aiServicesAccountName string

@description('AI project name')
param aiProjectName string

@description('Name of the application')
param applicationName string

@description('Display name of the application')
param displayName string = applicationName

@description('Agent references for the application')
param agents array = []

// Reference to existing Cognitive Services account and project
resource aiAccount 'Microsoft.CognitiveServices/accounts@2025-06-01' existing = {
  name: aiServicesAccountName

  resource project 'projects' existing = {
    name: aiProjectName
  }
}

// Cognitive Services Application (child resource of project)
resource application 'Microsoft.CognitiveServices/accounts/projects/applications@2025-10-01-preview' = {
  parent: aiAccount::project
  name: applicationName
  properties: {
    displayName: displayName
    agents: agents
    authorizationPolicy: {
      AuthorizationScheme: 'Channels'
    }
  }
}

// Outputs
output applicationName string = application.name
output baseUrl string = application.properties.baseUrl
output agentIdentityBlueprintId string = application.properties.agentIdentityBlueprint.clientId
