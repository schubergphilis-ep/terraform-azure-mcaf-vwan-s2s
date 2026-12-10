mock_provider "azurerm" {}

variables {
  resource_group = {
    name     = "rg-test"
    location = "westeurope"
  }

  virtual_wan_properties = {
    virtual_wan_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-test/providers/Microsoft.Network/virtualWans/vwan-test"
  }

  vpn_gateways = {
    test-gw = {
      name               = "vpngw-test"
      routing_preference = "Microsoft Network"
      scale_unit         = 1
      virtual_hub_id     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-test/providers/Microsoft.Network/virtualHubs/vhub-test"
      bgp_settings = {
        asn                            = 65515
        peer_weight                    = 0
        instance_0_bgp_peering_address = ["169.254.21.5", "169.254.21.9"]
        instance_1_bgp_peering_address = ["169.254.22.5", "169.254.22.9"]
      }
    }
  }

  vpn_sites            = {}
  vpn_site_connections = {}
}

run "multiple_custom_ips_per_instance" {
  command = plan

  assert {
    condition     = length(one(azurerm_vpn_gateway.this["test-gw"].bgp_settings[0].instance_0_bgp_peering_address).custom_ips) == 2
    error_message = "Expected two custom IPs on instance 0"
  }

  assert {
    condition     = length(one(azurerm_vpn_gateway.this["test-gw"].bgp_settings[0].instance_1_bgp_peering_address).custom_ips) == 2
    error_message = "Expected two custom IPs on instance 1"
  }
}

run "no_custom_ips_omits_blocks" {
  command = plan

  variables {
    vpn_gateways = {
      test-gw = {
        name               = "vpngw-test"
        routing_preference = "Microsoft Network"
        scale_unit         = 1
        virtual_hub_id     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-test/providers/Microsoft.Network/virtualHubs/vhub-test"
        bgp_settings = {
          asn         = 65515
          peer_weight = 0
        }
      }
    }
  }

  assert {
    condition     = length(azurerm_vpn_gateway.this["test-gw"].bgp_settings[0].instance_0_bgp_peering_address) == 0
    error_message = "Expected no instance 0 block without custom IPs"
  }
}
