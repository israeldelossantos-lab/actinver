- dashboard: liverpool_ventas
  title: "Liverpool · Desempeño Comercial (POC AlloyDB)"
  description: "Ventas, margen, canales y cumplimiento de metas por tienda. Datos dummy en AlloyDB."
  layout: newspaper
  preferred_viewer: dashboards-next
  crossfilter_enabled: true

  filters:
  - name: periodo
    title: "Periodo"
    type: field_filter
    default_value: "2026/01/01 to 2026/12/01"
    allow_multiple_values: true
    required: false
    ui_config:
      type: advanced
      display: popover
    model: liverpool
    explore: ventas
    field: lv_ventas.fecha_date

  - name: region
    title: "Región"
    type: field_filter
    default_value: ""
    allow_multiple_values: true
    required: false
    ui_config:
      type: checkboxes
      display: popover
    model: liverpool
    explore: ventas
    field: lv_ventas.region

  - name: departamento
    title: "Departamento"
    type: field_filter
    default_value: ""
    allow_multiple_values: true
    required: false
    ui_config:
      type: tag_list
      display: popover
    model: liverpool
    explore: ventas
    field: lv_ventas.departamento

  - name: canal
    title: "Canal"
    type: field_filter
    default_value: ""
    allow_multiple_values: true
    required: false
    ui_config:
      type: button_group
      display: inline
    model: liverpool
    explore: ventas
    field: lv_ventas.canal

  - name: estatus
    title: "Estatus"
    type: field_filter
    default_value: "Completada"
    allow_multiple_values: true
    required: false
    ui_config:
      type: button_group
      display: inline
    model: liverpool
    explore: ventas
    field: lv_ventas.estatus

  elements:
  # ---------------- KPIs ----------------
  - name: kpi_venta
    title: "Venta"
    model: liverpool
    explore: ventas
    type: single_value
    fields: [lv_ventas.venta_total]
    listen:
      periodo: lv_ventas.fecha_date
      region: lv_ventas.region
      departamento: lv_ventas.departamento
      canal: lv_ventas.canal
      estatus: lv_ventas.estatus
    row: 0
    col: 0
    width: 5
    height: 3

  - name: kpi_tickets
    title: "Tickets"
    model: liverpool
    explore: ventas
    type: single_value
    fields: [lv_ventas.tickets]
    listen:
      periodo: lv_ventas.fecha_date
      region: lv_ventas.region
      departamento: lv_ventas.departamento
      canal: lv_ventas.canal
      estatus: lv_ventas.estatus
    row: 0
    col: 5
    width: 5
    height: 3

  - name: kpi_ticket_prom
    title: "Ticket promedio"
    model: liverpool
    explore: ventas
    type: single_value
    fields: [lv_ventas.ticket_promedio]
    listen:
      periodo: lv_ventas.fecha_date
      region: lv_ventas.region
      departamento: lv_ventas.departamento
      canal: lv_ventas.canal
      estatus: lv_ventas.estatus
    row: 0
    col: 10
    width: 5
    height: 3

  - name: kpi_margen
    title: "Margen %"
    model: liverpool
    explore: ventas
    type: single_value
    fields: [lv_ventas.margen_pct]
    listen:
      periodo: lv_ventas.fecha_date
      region: lv_ventas.region
      departamento: lv_ventas.departamento
      canal: lv_ventas.canal
      estatus: lv_ventas.estatus
    row: 0
    col: 15
    width: 5
    height: 3

  - name: kpi_unidades
    title: "Unidades"
    model: liverpool
    explore: ventas
    type: single_value
    fields: [lv_ventas.unidades]
    listen:
      periodo: lv_ventas.fecha_date
      region: lv_ventas.region
      departamento: lv_ventas.departamento
      canal: lv_ventas.canal
      estatus: lv_ventas.estatus
    row: 0
    col: 20
    width: 4
    height: 3

  # ---------------- Tendencia ----------------
  - name: venta_mensual
    title: "Venta mensual"
    model: liverpool
    explore: ventas
    type: looker_area
    fields: [lv_ventas.fecha_month, lv_ventas.venta_total, lv_ventas.margen]
    sorts: [lv_ventas.fecha_month]
    limit: 500
    show_value_labels: false
    x_axis_gridlines: false
    y_axis_gridlines: true
    legend_position: center
    point_style: circle
    interpolation: monotone
    stacking: ''
    listen:
      periodo: lv_ventas.fecha_date
      region: lv_ventas.region
      departamento: lv_ventas.departamento
      canal: lv_ventas.canal
      estatus: lv_ventas.estatus
    row: 3
    col: 0
    width: 16
    height: 8

  - name: venta_canal
    title: "Venta por canal"
    model: liverpool
    explore: ventas
    type: looker_donut_multiples
    fields: [lv_ventas.canal, lv_ventas.venta_total]
    sorts: [lv_ventas.venta_total desc]
    limit: 10
    show_value_labels: true
    listen:
      periodo: lv_ventas.fecha_date
      region: lv_ventas.region
      departamento: lv_ventas.departamento
      canal: lv_ventas.canal
      estatus: lv_ventas.estatus
    row: 3
    col: 16
    width: 8
    height: 8

  # ---------------- Mezcla ----------------
  - name: venta_departamento
    title: "Venta y margen por departamento"
    model: liverpool
    explore: ventas
    type: looker_bar
    fields: [lv_ventas.departamento, lv_ventas.venta_total, lv_ventas.margen_pct]
    sorts: [lv_ventas.venta_total desc]
    limit: 20
    show_value_labels: true
    label_density: 25
    y_axes: [{label: '', orientation: bottom, series: [{axisId: lv_ventas.venta_total, id: lv_ventas.venta_total}]},
             {label: '', orientation: top, series: [{axisId: lv_ventas.margen_pct, id: lv_ventas.margen_pct}]}]
    series_types:
      lv_ventas.margen_pct: scatter
    listen:
      periodo: lv_ventas.fecha_date
      region: lv_ventas.region
      departamento: lv_ventas.departamento
      canal: lv_ventas.canal
      estatus: lv_ventas.estatus
    row: 11
    col: 0
    width: 12
    height: 9

  - name: venta_region
    title: "Venta por región"
    model: liverpool
    explore: ventas
    type: looker_column
    fields: [lv_ventas.region, lv_ventas.venta_total, lv_ventas.tickets]
    sorts: [lv_ventas.venta_total desc]
    limit: 10
    show_value_labels: true
    series_types:
      lv_ventas.tickets: line
    y_axes: [{label: '', orientation: left, series: [{axisId: lv_ventas.venta_total, id: lv_ventas.venta_total}]},
             {label: '', orientation: right, series: [{axisId: lv_ventas.tickets, id: lv_ventas.tickets}]}]
    listen:
      periodo: lv_ventas.fecha_date
      region: lv_ventas.region
      departamento: lv_ventas.departamento
      canal: lv_ventas.canal
      estatus: lv_ventas.estatus
    row: 11
    col: 12
    width: 12
    height: 9

  - name: metodo_pago
    title: "Método de pago"
    model: liverpool
    explore: ventas
    type: looker_bar
    fields: [lv_ventas.metodo_pago, lv_ventas.venta_total]
    sorts: [lv_ventas.venta_total desc]
    limit: 10
    show_value_labels: true
    listen:
      periodo: lv_ventas.fecha_date
      region: lv_ventas.region
      departamento: lv_ventas.departamento
      canal: lv_ventas.canal
      estatus: lv_ventas.estatus
    row: 20
    col: 0
    width: 8
    height: 7

  - name: segmento_cliente
    title: "Venta por segmento de cliente"
    model: liverpool
    explore: ventas
    type: looker_pie
    fields: [lv_ventas.segmento, lv_ventas.venta_total]
    sorts: [lv_ventas.venta_total desc]
    limit: 10
    value_labels: legend
    label_type: labPer
    inner_radius: 50
    listen:
      periodo: lv_ventas.fecha_date
      region: lv_ventas.region
      departamento: lv_ventas.departamento
      canal: lv_ventas.canal
      estatus: lv_ventas.estatus
    row: 20
    col: 8
    width: 8
    height: 7

  - name: venta_dia_semana
    title: "Venta por día de la semana"
    model: liverpool
    explore: ventas
    type: looker_column
    fields: [lv_ventas.fecha_day_of_week, lv_ventas.venta_total]
    sorts: [lv_ventas.fecha_day_of_week]
    limit: 7
    show_value_labels: false
    listen:
      periodo: lv_ventas.fecha_date
      region: lv_ventas.region
      departamento: lv_ventas.departamento
      canal: lv_ventas.canal
      estatus: lv_ventas.estatus
    row: 20
    col: 16
    width: 8
    height: 7

  # ---------------- Tiendas ----------------
  - name: ranking_tiendas
    title: "Ranking de tiendas"
    model: liverpool
    explore: ventas
    type: looker_grid
    fields: [lv_ventas.tienda, lv_ventas.region, lv_ventas.formato, lv_ventas.venta_total,
             lv_ventas.tickets, lv_ventas.ticket_promedio, lv_ventas.margen_pct]
    sorts: [lv_ventas.venta_total desc]
    limit: 25
    show_row_numbers: true
    table_theme: white
    enable_conditional_formatting: true
    conditional_formatting: [{type: along a scale..., value: !!null '', background_color: '',
        font_color: !!null '', color_application: {collection_id: legacy, palette_id: legacy_sequential3},
        bold: false, italic: false, strikethrough: false, fields: [lv_ventas.venta_total]}]
    listen:
      periodo: lv_ventas.fecha_date
      region: lv_ventas.region
      departamento: lv_ventas.departamento
      canal: lv_ventas.canal
      estatus: lv_ventas.estatus
    row: 27
    col: 0
    width: 14
    height: 10

  - name: real_vs_meta
    title: "Venta real vs meta (mensual)"
    model: liverpool
    explore: cumplimiento_metas
    type: looker_column
    fields: [lv_metas.mes_month, lv_metas.venta_real, lv_metas.meta, lv_metas.cumplimiento]
    sorts: [lv_metas.mes_month]
    limit: 500
    series_types:
      lv_metas.meta: line
      lv_metas.cumplimiento: scatter
    y_axes: [{label: '', orientation: left, series: [{axisId: lv_metas.venta_real, id: lv_metas.venta_real},
               {axisId: lv_metas.meta, id: lv_metas.meta}]},
             {label: 'Cumplimiento', orientation: right, series: [{axisId: lv_metas.cumplimiento, id: lv_metas.cumplimiento}]}]
    listen:
      region: lv_metas.region
    row: 27
    col: 14
    width: 10
    height: 10
