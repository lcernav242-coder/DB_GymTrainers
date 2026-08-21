-- FUNCTION: public.fn_saldo_membresia(integer)

-- DROP FUNCTION IF EXISTS public.fn_saldo_membresia(integer);

CREATE OR REPLACE FUNCTION public.fn_saldo_membresia(
	p_id_membresia_cliente integer)
    RETURNS numeric
    LANGUAGE 'sql'
    COST 100
    STABLE PARALLEL UNSAFE
AS $BODY$
    SELECT
        COALESCE(
            (
                SELECT GREATEST(
                    m.precio - COALESCE(SUM(pg.monto), 0),
                    0
                )
                FROM public.membresia_cliente AS mc

                INNER JOIN public.membresia AS m
                    ON m.id_membresia = mc.id_membresia

                LEFT JOIN public.pago AS pg
                    ON pg.id_membresia_cliente =
                       mc.id_membresia_cliente

                WHERE mc.id_membresia_cliente =
                      p_id_membresia_cliente

                GROUP BY m.precio
            ),
            0
        )::NUMERIC(12,2);
$BODY$;

ALTER FUNCTION public.fn_saldo_membresia(integer)
    OWNER TO unc;

