connection: "alloydb_liverpool"
label: "Liverpool (AlloyDB)"

# POC Liverpool: datos dummy en AlloyDB (schema retail).
# Vistas y dashboards viven en /liverpool para no mezclarse con el modelo demos_looker.
include: "/liverpool/**/*.view.lkml"
include: "/liverpool/**/*.dashboard.lookml"

named_value_format: lv_mxn {
  value_format: "[>=1000000]$#,##0.0,,\"M\";[>=1000]$#,##0.0,\"K\";$#,##0"
}

datagroup: liverpool_diario {
  sql_trigger: SELECT CURRENT_DATE ;;
  max_cache_age: "24 hours"
}

persist_with: liverpool_diario

explore: ventas {
  label: "Ventas Liverpool"
  description: "Ventas a nivel artículo con tienda, producto y cliente (vista retail.vw_ventas_detalle)."
  view_name: lv_ventas
}

explore: cumplimiento_metas {
  label: "Cumplimiento de Metas"
  description: "Venta real vs meta mensual por tienda."
  view_name: lv_metas
}
