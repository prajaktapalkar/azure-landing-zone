targetScope = 'tenant'

param platformMgName string = 'alz-platform'
param landingZonesMgName string = 'alz-landingzones'
param sandboxesMgName string = 'alz-sandboxes'

resource platformMg 'Microsoft.Management/managementGroups@2021-04-01' = {
  name: platformMgName
  properties: {
    displayName: 'Platform'
  }
}

resource landingZonesMg 'Microsoft.Management/managementGroups@2021-04-01' = {
  name: landingZonesMgName
  properties: {
    displayName: 'Landing Zones'
  }
}

resource sandboxesMg 'Microsoft.Management/managementGroups@2021-04-01' = {
  name: sandboxesMgName
  properties: {
    displayName: 'Sandboxes'
  }
}

output platformMgId string = platformMg.id
output landingZonesMgId string = landingZonesMg.id
output sandboxesMgId string = sandboxesMg.id
