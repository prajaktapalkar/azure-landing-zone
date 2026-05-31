targetScope = 'subscription'

param location string = 'eastus'
param projectName string = 'alz'
param environment string = 'demo'

resource networkingRg 'Microsoft.Resources/resourceGroups@2021-04-01' = {
  name: '${projectName}-networking-rg'
  location: location
  tags: {
    Project: projectName
    Environment: environment
    Layer: 'Networking'
    ManagedBy: 'Bicep-IaC'
  }
}

resource governanceRg 'Microsoft.Resources/resourceGroups@2021-04-01' = {
  name: '${projectName}-governance-rg'
  location: location
  tags: {
    Project: projectName
    Environment: environment
    Layer: 'Governance'
    ManagedBy: 'Bicep-IaC'
  }
}

module networking 'modules/networking.bicep' = {
  name: 'networkingDeployment'
  scope: networkingRg
  params: {
    location: location
  }
}

output networkingRgName string = networkingRg.name
output governanceRgName string = governanceRg.name
output hubVnetId string = networking.outputs.hubVnetId
