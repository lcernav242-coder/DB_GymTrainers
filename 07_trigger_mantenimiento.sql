-- FUNCTION: public.fn_validar_pago_membresia()

-- DROP FUNCTION IF EXISTS public.fn_validar_pago_membresia();

CREATE OR REPLACE FUNCTION public.fn_validar_pago_membresia()
    RETURNS trigger
    LANGUAGE 'plpgsql'
    COST 100
    VOLATILE NOT LEAKPROOF
AS $BODY$
DECLARE
    v_saldo_pendiente NUMERIC(10,2);
BEGIN
    -- Validar que el monto sea positivo
    IF NEW.monto <= 0 THEN
        RAISE EXCEPTION
            'El monto del pago debe ser mayor que cero';
    END IF;

    -- Obtener el saldo de la membresía
    SELECT mc.saldo_pendiente
    INTO v_saldo_pendiente
    FROM public.membresia_cliente AS mc
    WHERE mc.id_membresia_cliente =
          NEW.id_membresia_cliente
    FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION
            'La membresía del cliente no existe';
    END IF;

    -- Validar que el pago no supere el saldo
    IF NEW.monto > v_saldo_pendiente THEN
        RAISE EXCEPTION
            'El pago de % supera el saldo pendiente de %',
            NEW.monto,
            v_saldo_pendiente;
    END IF;

    RETURN NEW;
END;
$BODY$;

ALTER FUNCTION public.fn_validar_pago_membresia()
    OWNER TO unc;
