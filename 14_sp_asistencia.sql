-- PROCEDURE: public.sp_registrar_asistencia(character varying, character varying)

-- DROP PROCEDURE IF EXISTS public.sp_registrar_asistencia(character varying, character varying);

CREATE OR REPLACE PROCEDURE public.sp_registrar_asistencia(
	IN p_dni character varying,
	IN p_tipo character varying)
LANGUAGE 'plpgsql'
AS $BODY$
DECLARE
    v_id_cliente INTEGER;
BEGIN
    -- Validar el tipo de asistencia
    IF p_tipo NOT IN ('Ingreso', 'Salida') THEN
        RAISE EXCEPTION
            'El tipo debe ser Ingreso o Salida';
    END IF;

    -- Buscar al cliente por su DNI
    SELECT c.id_cliente
    INTO v_id_cliente
    FROM public.cliente AS c

    INNER JOIN public.persona AS p
        ON p.id_persona = c.id_persona

    WHERE p.dni = p_dni;

    -- Validar que el cliente exista
    IF v_id_cliente IS NULL THEN
        RAISE EXCEPTION
            'No existe un cliente con el DNI %', p_dni;
    END IF;

    -- Registrar la asistencia
    INSERT INTO public.asistencia
        (id_cliente, fecha_hora, tipo)
    VALUES
        (v_id_cliente, CURRENT_TIMESTAMP, p_tipo);
END;
$BODY$;
ALTER PROCEDURE public.sp_registrar_asistencia(character varying, character varying)
    OWNER TO unc;

