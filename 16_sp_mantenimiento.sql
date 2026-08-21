-- PROCEDURE: public.sp_registrar_mantenimiento(character varying, character varying, character varying, numeric, character varying)

-- DROP PROCEDURE IF EXISTS public.sp_registrar_mantenimiento(character varying, character varying, character varying, numeric, character varying);

CREATE OR REPLACE PROCEDURE public.sp_registrar_mantenimiento(
	IN p_numero_serie character varying,
	IN p_dni_empleado character varying,
	IN p_descripcion character varying,
	IN p_costo numeric,
	IN p_nuevo_estado character varying)
LANGUAGE 'plpgsql'
AS $BODY$
DECLARE
    v_id_equipo INTEGER;
    v_id_empleado INTEGER;
BEGIN
    -- Validar el costo
    IF p_costo < 0 THEN
        RAISE EXCEPTION
            'El costo no puede ser negativo';
    END IF;

    -- Buscar el equipo
    SELECT eq.id_equipo
    INTO v_id_equipo
    FROM public.equipo AS eq
    WHERE eq.numero_serie = p_numero_serie;

    IF v_id_equipo IS NULL THEN
        RAISE EXCEPTION
            'No existe un equipo con la serie %',
            p_numero_serie;
    END IF;

    -- Buscar al empleado
    SELECT em.id_empleado
    INTO v_id_empleado
    FROM public.empleado AS em

    INNER JOIN public.persona AS p
        ON p.id_persona = em.id_persona

    WHERE p.dni = p_dni_empleado;

    IF v_id_empleado IS NULL THEN
        RAISE EXCEPTION
            'No existe un empleado con el DNI %',
            p_dni_empleado;
    END IF;

    -- Registrar el mantenimiento
    INSERT INTO public.mantenimiento
        (
            id_equipo,
            id_empleado,
            fecha,
            descripcion,
            costo
        )
    VALUES
        (
            v_id_equipo,
            v_id_empleado,
            CURRENT_DATE,
            p_descripcion,
            p_costo
        );

    -- Actualizar el estado del equipo
    UPDATE public.equipo
    SET estado = p_nuevo_estado
    WHERE id_equipo = v_id_equipo;
END;
$BODY$;
ALTER PROCEDURE public.sp_registrar_mantenimiento(character varying, character varying, character varying, numeric, character varying)
    OWNER TO unc;

