-- FUNCTION: public.fn_total_venta(integer)

-- DROP FUNCTION IF EXISTS public.fn_total_venta(integer);

CREATE OR REPLACE FUNCTION public.fn_total_venta(
	p_id_venta integer)
    RETURNS numeric
    LANGUAGE 'sql'
    COST 100
    STABLE PARALLEL UNSAFE
AS $BODY$
    SELECT
        COALESCE(
            SUM(dv.cantidad * dv.precio_unitario),
            0
        )::NUMERIC(12,2)
    FROM public.detalle_venta AS dv
    WHERE dv.id_venta = p_id_venta;
$BODY$;

ALTER FUNCTION public.fn_total_venta(integer)
    OWNER TO unc;

