view: lv_metas {
  label: "Metas"
  derived_table: {
    sql:
      SELECT m.tienda_id,
             t.nombre  AS tienda,
             t.region,
             t.formato,
             m.mes,
             m.meta_venta,
             COALESCE(r.venta_real, 0) AS venta_real
      FROM retail.meta_mensual m
      JOIN retail.tienda t ON t.tienda_id = m.tienda_id
      LEFT JOIN (
        SELECT tienda_id, DATE_TRUNC('month', fecha)::date AS mes, SUM(total) AS venta_real
        FROM retail.venta
        GROUP BY 1, 2
      ) r ON r.tienda_id = m.tienda_id AND r.mes = m.mes ;;
  }

  dimension: pk {
    primary_key: yes
    hidden: yes
    sql: ${TABLE}.tienda_id || '-' || ${TABLE}.mes ;;
  }

  dimension: tienda {
    sql: ${TABLE}.tienda ;;
  }

  dimension: region {
    label: "Región"
    sql: ${TABLE}.region ;;
  }

  dimension: formato {
    sql: ${TABLE}.formato ;;
  }

  dimension_group: mes {
    type: time
    timeframes: [month, quarter, year]
    datatype: date
    convert_tz: no
    sql: ${TABLE}.mes ;;
  }

  measure: meta {
    type: sum
    sql: ${TABLE}.meta_venta ;;
    value_format_name: lv_mxn
  }

  measure: venta_real {
    label: "Venta real"
    type: sum
    sql: ${TABLE}.venta_real ;;
    value_format_name: lv_mxn
  }

  measure: cumplimiento {
    label: "Cumplimiento %"
    type: number
    sql: 1.0 * ${venta_real} / NULLIF(${meta}, 0) ;;
    value_format_name: percent_1
  }

  measure: brecha {
    label: "Brecha vs meta"
    type: number
    sql: ${venta_real} - ${meta} ;;
    value_format_name: lv_mxn
  }
}
