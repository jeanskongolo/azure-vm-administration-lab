param location string = resourceGroup().location

resource nsg 'Microsoft.Network/networkSecurityGroups@2023-09-01' = {
  name: 'AZ104-BICEP-NSG'
  location: location
  properties: {
    securityRules: []
  }
}

output nsgName string = nsg.name
