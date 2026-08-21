-- View: public.vw_inventario_productos

-- DROP VIEW public.vw_inventario_productos;

CREATE OR REPLACE VIEW public.vw_inventario_productos
 AS
 SELECT pr.id_producto,
    cp.nombre AS categoria,
    pr.nombre AS producto,
    pr.marca,
    pr.precio,
    pr.stock_actual,
    COALESCE(( SELECT sum(dv.cantidad) AS sum
           FROM detalle_venta dv
          WHERE dv.id_producto = pr.id_producto), 0::bigint) AS unidades_vendidas,
    COALESCE(( SELECT sum(dv.cantidad::numeric * dv.precio_unitario) AS sum
           FROM detalle_venta dv
          WHERE dv.id_producto = pr.id_producto), 0::numeric) AS ingreso_generado,
        CASE
            WHEN pr.stock_actual <= 20 THEN 'Stock bajo'::text
            ELSE 'Stock disponible'::text
        END AS situacion_stock
   FROM producto pr
     JOIN categoria_producto cp ON cp.id_categoria = pr.id_categoria;

ALTER TABLE public.vw_inventario_productos
    OWNER TO unc;

