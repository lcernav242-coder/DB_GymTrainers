-- FUNCTION: public.fn_variacion_peso_cliente(integer)

-- DROP FUNCTION IF EXISTS public.fn_variacion_peso_cliente(integer);

CREATE OR REPLACE FUNCTION public.fn_variacion_peso_cliente(
	p_id_cliente integer)
    RETURNS numeric
    LANGUAGE 'sql'
    COST 100
    STABLE PARALLEL UNSAFE
AS $BODY$
    SELECT
        COALESCE(
            (
                SELECT sp.peso
                FROM public.seguimiento_progreso AS sp
                WHERE sp.id_cliente = p_id_cliente
                ORDER BY sp.fecha DESC
                LIMIT 1
            )
            -
            (
                SELECT sp.peso
                FROM public.seguimiento_progreso AS sp
                WHERE sp.id_cliente = p_id_cliente
                ORDER BY sp.fecha ASC
                LIMIT 1
            ),
            0
        )::NUMERIC(6,2);
$BODY$;

ALTER FUNCTION public.fn_variacion_peso_cliente(integer)
    OWNER TO unc;

