resource "azurerm_dns_aaaa_record" "dns_aaaa_records" {
  for_each = var.dns_aaaa_records

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  ttl                 = each.value.ttl
  zone_name           = each.value.zone_name
  records             = each.value.records
  tags                = each.value.tags
  target_resource_id  = each.value.target_resource_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

