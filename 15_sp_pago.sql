-- PROCEDURE: public.sp_registrar_pago(character varying, character varying, numeric, character varying)

-- DROP PROCEDURE IF EXISTS public.sp_registrar_pago(character varying, character varying, numeric, character varying);

CREATE OR REPLACE PROCEDURE public.sp_registrar_pago(
	IN p_dni character varying,
	IN p_metodo character varying,
	IN p_monto numeric,
	IN p_observacion character varying)
LANGUAGE 'plpgsql'
AS $BODY$
DECLARE
    v_id_membresia_cliente INTEGER;
    v_id_metodo INTEGER;
    v_saldo_actual NUMERIC(10,2);
BEGIN
    -- Validar el monto
    IF p_monto <= 0 THEN
        RAISE EXCEPTION
            'El monto debe ser mayor que cero';
    END IF;

    -- Buscar la membresía del cliente
    SELECT
        mc.id_membresia_cliente,
        mc.saldo_pendiente
    INTO
        v_id_membresia_cliente,
        v_saldo_actual
    FROM public.membresia_cliente AS mc

    INNER JOIN public.cliente AS c
        ON c.id_cliente = mc.id_cliente

    INNER JOIN public.persona AS p
        ON p.id_persona = c.id_persona

    WHERE p.dni = p_dni
      AND mc.estado IN ('Activa', 'Suspendida')

    ORDER BY mc.fecha_inicio DESC
    LIMIT 1;

    IF v_id_membresia_cliente IS NULL THEN
        RAISE EXCEPTION
            'El cliente no tiene una membresía disponible';
    END IF;

    -- Buscar el método de pago
    SELECT mp.id_metodo
    INTO v_id_metodo
    FROM public.metodo_pago AS mp
    WHERE LOWER(TRIM(mp.nombre)) =
          LOWER(TRIM(p_metodo));

    IF v_id_metodo IS NULL THEN
        RAISE EXCEPTION
            'El método de pago no existe';
    END IF;

    -- Evitar pagos mayores al saldo
    IF p_monto > v_saldo_actual THEN
        RAISE EXCEPTION
            'El pago supera el saldo pendiente de %',
            v_saldo_actual;
    END IF;

    -- Registrar el pago
    INSERT INTO public.pago
        (
            id_membresia_cliente,
            id_metodo,
            fecha_pago,
            monto,
            observacion
        )
    VALUES
        (
            v_id_membresia_cliente,
            v_id_metodo,
            CURRENT_TIMESTAMP,
            p_monto,
            p_observacion
        );

    -- Actualizar el saldo
    UPDATE public.membresia_cliente
    SET saldo_pendiente =
        GREATEST(saldo_pendiente - p_monto, 0)
    WHERE id_membresia_cliente =
          v_id_membresia_cliente;
END;
$BODY$;
ALTER PROCEDURE public.sp_registrar_pago(character varying, character varying, numeric, character varying)
    OWNER TO unc;

