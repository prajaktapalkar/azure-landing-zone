param location string = 'eastus'
param hubVnetAddressPrefix string = '10.0.0.0/16'
param spoke1VnetAddressPrefix string = '10.1.0.0/16'
param spoke2VnetAddressPrefix string = '10.2.0.0/16'

resource hubVnet 'Microsoft.Network/virtualNetworks@2022-07-01' = {
  name: 'alz-hub-vnet'
  location: location
  tags: { Role: 'Hub', Layer: 'Networking' }
  properties: {
    addressSpace: { addressPrefixes: [hubVnetAddressPrefix] }
    subnets: [
      { name: 'GatewaySubnet', properties: { addressPrefix: '10.0.1.0/24' } }
      { name: 'ManagementSubnet', properties: { addressPrefix: '10.0.2.0/24' } }
      { name: 'SharedServicesSubnet', properties: { addressPrefix: '10.0.3.0/24' } }
    ]
  }
}

resource spoke1Vnet 'Microsoft.Network/virtualNetworks@2022-07-01' = {
  name: 'alz-spoke1-vnet'
  location: location
  tags: { Role: 'Spoke1', Workload: 'Production' }
  properties: {
    addressSpace: { addressPrefixes: [spoke1VnetAddressPrefix] }
    subnets: [
      { name: 'AppSubnet', properties: { addressPrefix: '10.1.1.0/24' } }
    ]
  }
}

resource spoke2Vnet 'Microsoft.Network/virtualNetworks@2022-07-01' = {
  name: 'alz-spoke2-vnet'
  location: location
  tags: { Role: 'Spoke2', Workload: 'Development' }
  properties: {
    addressSpace: { addressPrefixes: [spoke2VnetAddressPrefix] }
    subnets: [
      { name: 'DevSubnet', properties: { addressPrefix: '10.2.1.0/24' } }
    ]
  }
}

output hubVnetId string = hubVnet.id
output spoke1VnetId string = spoke1Vnet.id
output spoke2VnetId string = spoke2Vnet.id
