-- FUNCTION: public.fn_actualizar_stock_movimiento()

-- DROP FUNCTION IF EXISTS public.fn_actualizar_stock_movimiento();

CREATE OR REPLACE FUNCTION public.fn_actualizar_stock_movimiento()
    RETURNS trigger
    LANGUAGE 'plpgsql'
    COST 100
    VOLATILE NOT LEAKPROOF
AS $BODY$
DECLARE
    v_stock_actual INTEGER;
BEGIN
    -- Validar la cantidad
    IF NEW.cantidad <= 0 THEN
        RAISE EXCEPTION
            'La cantidad debe ser mayor que cero';
    END IF;

    -- Obtener y bloquear temporalmente el producto
    SELECT pr.stock_actual
    INTO v_stock_actual
    FROM public.producto AS pr
    WHERE pr.id_producto = NEW.id_producto
    FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION
            'El producto no existe';
    END IF;

    -- Actualizar el stock según el movimiento
    IF NEW.tipo = 'Ingreso' THEN

        UPDATE public.producto
        SET stock_actual = stock_actual + NEW.cantidad
        WHERE id_producto = NEW.id_producto;

    ELSIF NEW.tipo IN ('Salida', 'Merma') THEN

        IF v_stock_actual < NEW.cantidad THEN
            RAISE EXCEPTION
                'Stock insuficiente. Stock disponible: %',
                v_stock_actual;
        END IF;

        UPDATE public.producto
        SET stock_actual = stock_actual - NEW.cantidad
        WHERE id_producto = NEW.id_producto;

    ELSE
        RAISE EXCEPTION
            'El tipo debe ser Ingreso, Salida o Merma';
    END IF;

    RETURN NEW;
END;
$BODY$;

ALTER FUNCTION public.fn_actualizar_stock_movimiento()
    OWNER TO unc;
