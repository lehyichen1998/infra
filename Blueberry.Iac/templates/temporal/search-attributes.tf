resource "temporalcloud_namespace_search_attribute" "default" {
  for_each = var.custom_search_attributes

  namespace_id = temporalcloud_namespace.default.id
  name         = each.key
  type         = each.value
}
