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
    }
  }

  vpn_sites = {
    test-site = {
      name          = "vpnsite-test"
      address_cidrs = ["10.0.0.0/24"]
      links = [{
        name       = "link-test"
        ip_address = "1.2.3.4"
      }]
    }
  }
}

# Test: no routing block when routing is omitted (Azure / routing intent manages it)
run "routing_omitted" {
  command = plan

  variables {
    vpn_site_connections = {
      test-conn = {
        name                 = "conn-test"
        vpn_gateway_name     = "test-gw"
        remote_vpn_site_name = "test-site"
        vpn_links = [{
          name                 = "link-conn-test"
          vpn_site_link_number = 0
          shared_key           = "test-shared-key"
        }]
      }
    }
  }

  assert {
    condition     = length(azurerm_vpn_gateway_connection.this["test-conn"].routing) == 0
    error_message = "Expected no routing block when routing is not set"
  }
}

# Test: routing with propagation and inbound/outbound route maps
run "routing_with_route_maps" {
  command = plan

  variables {
    vpn_site_connections = {
      test-conn = {
        name                 = "conn-test"
        vpn_gateway_name     = "test-gw"
        remote_vpn_site_name = "test-site"
        routing = {
          associated_route_table_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-test/providers/Microsoft.Network/virtualHubs/vhub-test/hubRouteTables/defaultRouteTable"
          propagated_route_table = {
            route_table_ids = ["/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-test/providers/Microsoft.Network/virtualHubs/vhub-test/hubRouteTables/noneRouteTable"]
            labels          = ["none"]
          }
          inbound_route_map_id  = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-test/providers/Microsoft.Network/virtualHubs/vhub-test/routeMaps/rm-in"
          outbound_route_map_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-test/providers/Microsoft.Network/virtualHubs/vhub-test/routeMaps/rm-out"
        }
        vpn_links = [{
          name                 = "link-conn-test"
          vpn_site_link_number = 0
          shared_key           = "test-shared-key"
        }]
      }
    }
  }

  assert {
    condition     = endswith(azurerm_vpn_gateway_connection.this["test-conn"].routing[0].associated_route_table, "/hubRouteTables/defaultRouteTable")
    error_message = "Associated route table not set"
  }

  assert {
    condition     = endswith(azurerm_vpn_gateway_connection.this["test-conn"].routing[0].outbound_route_map_id, "/routeMaps/rm-out")
    error_message = "Outbound route map not set"
  }

  assert {
    condition     = endswith(azurerm_vpn_gateway_connection.this["test-conn"].routing[0].inbound_route_map_id, "/routeMaps/rm-in")
    error_message = "Inbound route map not set"
  }

  assert {
    condition     = contains(azurerm_vpn_gateway_connection.this["test-conn"].routing[0].propagated_route_table[0].labels, "none")
    error_message = "Propagated route table labels not set"
  }
}

# Test: routing with only an outbound route map, no propagation block
run "routing_outbound_only" {
  command = plan

  variables {
    vpn_site_connections = {
      test-conn = {
        name                 = "conn-test"
        vpn_gateway_name     = "test-gw"
        remote_vpn_site_name = "test-site"
        routing = {
          associated_route_table_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-test/providers/Microsoft.Network/virtualHubs/vhub-test/hubRouteTables/defaultRouteTable"
          outbound_route_map_id     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-test/providers/Microsoft.Network/virtualHubs/vhub-test/routeMaps/rm-out"
        }
        vpn_links = [{
          name                 = "link-conn-test"
          vpn_site_link_number = 0
          shared_key           = "test-shared-key"
        }]
      }
    }
  }

  assert {
    condition     = length(azurerm_vpn_gateway_connection.this["test-conn"].routing[0].propagated_route_table) == 0
    error_message = "Expected no propagated_route_table block"
  }
}
