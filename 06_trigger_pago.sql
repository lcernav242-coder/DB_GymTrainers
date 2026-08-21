-- FUNCTION: public.fn_equipo_operativo_mantenimiento()

-- DROP FUNCTION IF EXISTS public.fn_equipo_operativo_mantenimiento();

CREATE OR REPLACE FUNCTION public.fn_equipo_operativo_mantenimiento()
    RETURNS trigger
    LANGUAGE 'plpgsql'
    COST 100
    VOLATILE NOT LEAKPROOF
AS $BODY$
BEGIN
    UPDATE public.equipo
    SET estado = 'Operativo'
    WHERE id_equipo = NEW.id_equipo;

    RETURN NEW;
END;
$BODY$;

ALTER FUNCTION public.fn_equipo_operativo_mantenimiento()
    OWNER TO unc;
