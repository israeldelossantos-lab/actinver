view: lv_ventas {
  sql_table_name: retail.vw_ventas_detalle ;;
  label: "Ventas"

  # ---------------- Llave ----------------
  dimension: pk {
    primary_key: yes
    hidden: yes
    sql: ${TABLE}.venta_id || '-' || ${TABLE}.producto_id ;;
  }

  # ---------------- Ticket ----------------
  dimension: venta_id {
    group_label: "Ticket"
    type: number
    sql: ${TABLE}.venta_id ;;
    value_format_name: id
  }

  dimension: ticket {
    group_label: "Ticket"
    sql: ${TABLE}.ticket ;;
  }

  dimension_group: fecha {
    label: "Venta"
    type: time
    timeframes: [date, week, month, month_name, quarter, year, day_of_week]
    datatype: date
    convert_tz: no
    sql: ${TABLE}.fecha ;;
  }

  dimension: hora {
    group_label: "Ticket"
    label: "Hora del día"
    type: number
    sql: EXTRACT(HOUR FROM ${TABLE}.fecha_hora) ;;
  }

  dimension: canal {
    group_label: "Ticket"
    sql: ${TABLE}.canal ;;
  }

  dimension: metodo_pago {
    group_label: "Ticket"
    label: "Método de pago"
    sql: ${TABLE}.metodo_pago ;;
  }

  dimension: estatus {
    group_label: "Ticket"
    sql: ${TABLE}.estatus ;;
  }

  # ---------------- Tienda ----------------
  dimension: tienda_id {
    group_label: "Tienda"
    type: number
    hidden: yes
    sql: ${TABLE}.tienda_id ;;
  }

  dimension: tienda {
    group_label: "Tienda"
    sql: ${TABLE}.tienda ;;
  }

  dimension: formato {
    group_label: "Tienda"
    sql: ${TABLE}.formato ;;
  }

  dimension: region {
    group_label: "Tienda"
    label: "Región"
    sql: ${TABLE}.region ;;
  }

  dimension: estado_tienda {
    group_label: "Tienda"
    label: "Estado"
    sql: ${TABLE}.estado_tienda ;;
  }

  dimension: ciudad_tienda {
    group_label: "Tienda"
    label: "Ciudad"
    sql: ${TABLE}.ciudad_tienda ;;
  }

  # ---------------- Producto ----------------
  dimension: departamento {
    group_label: "Producto"
    sql: ${TABLE}.departamento ;;
  }

  dimension: categoria {
    group_label: "Producto"
    label: "Categoría"
    sql: ${TABLE}.categoria ;;
  }

  dimension: marca {
    group_label: "Producto"
    sql: ${TABLE}.marca ;;
  }

  dimension: producto {
    group_label: "Producto"
    sql: ${TABLE}.producto ;;
  }

  dimension: sku {
    group_label: "Producto"
    label: "SKU"
    sql: ${TABLE}.sku ;;
  }

  # ---------------- Cliente ----------------
  dimension: cliente_id {
    group_label: "Cliente"
    type: number
    hidden: yes
    sql: ${TABLE}.cliente_id ;;
  }

  dimension: tipo_cliente {
    group_label: "Cliente"
    label: "Cliente identificado"
    sql: CASE WHEN ${TABLE}.cliente_id IS NULL THEN 'Anónimo' ELSE 'Identificado' END ;;
  }

  dimension: segmento {
    group_label: "Cliente"
    sql: COALESCE(${TABLE}.segmento, 'Anónimo') ;;
  }

  dimension: genero {
    group_label: "Cliente"
    label: "Género"
    sql: ${TABLE}.genero ;;
  }

  dimension: edad {
    group_label: "Cliente"
    type: number
    sql: ${TABLE}.edad ;;
  }

  dimension: rango_edad {
    group_label: "Cliente"
    label: "Rango de edad"
    type: tier
    tiers: [25, 35, 45, 55, 65]
    style: integer
    sql: ${edad} ;;
  }

  dimension: tiene_tarjeta_departamental {
    group_label: "Cliente"
    label: "Tiene tarjeta departamental"
    type: yesno
    sql: ${TABLE}.tiene_tarjeta_departamental ;;
  }

  # ---------------- Importes (línea) ----------------
  dimension: cantidad {
    hidden: yes
    type: number
    sql: ${TABLE}.cantidad ;;
  }

  dimension: importe {
    hidden: yes
    type: number
    sql: ${TABLE}.importe ;;
  }

  dimension: costo {
    hidden: yes
    type: number
    sql: ${TABLE}.costo ;;
  }

  dimension: descuento {
    hidden: yes
    type: number
    sql: ${TABLE}.descuento ;;
  }

  # ---------------- Medidas ----------------
  measure: venta_total {
    label: "Venta"
    type: sum
    sql: ${importe} ;;
    value_format_name: lv_mxn
    drill_fields: [detalle*]
  }

  measure: costo_total {
    label: "Costo"
    type: sum
    sql: ${costo} ;;
    value_format_name: lv_mxn
  }

  measure: margen {
    label: "Margen bruto"
    type: number
    sql: ${venta_total} - ${costo_total} ;;
    value_format_name: lv_mxn
  }

  measure: margen_pct {
    label: "Margen %"
    type: number
    sql: 1.0 * ${margen} / NULLIF(${venta_total}, 0) ;;
    value_format_name: percent_1
  }

  measure: descuento_total {
    label: "Descuentos"
    type: sum
    sql: ${descuento} ;;
    value_format_name: lv_mxn
  }

  measure: unidades {
    type: sum
    sql: ${cantidad} ;;
    value_format_name: decimal_0
  }

  measure: tickets {
    type: count_distinct
    sql: ${venta_id} ;;
    value_format_name: decimal_0
    drill_fields: [detalle*]
  }

  measure: ticket_promedio {
    label: "Ticket promedio"
    type: number
    sql: 1.0 * ${venta_total} / NULLIF(${tickets}, 0) ;;
    value_format: "$#,##0"
  }

  measure: clientes {
    label: "Clientes únicos"
    type: count_distinct
    sql: ${cliente_id} ;;
    value_format_name: decimal_0
  }

  set: detalle {
    fields: [ticket, fecha_date, tienda, canal, departamento, producto, unidades, venta_total]
  }
}
