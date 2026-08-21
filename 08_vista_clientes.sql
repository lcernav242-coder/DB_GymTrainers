-- View: public.vw_clientes_membresias

-- DROP VIEW public.vw_clientes_membresias;

CREATE OR REPLACE VIEW public.vw_clientes_membresias
 AS
 SELECT mc.id_membresia_cliente,
    c.id_cliente,
    p.dni,
    concat_ws(' '::text, p.nombres, p.apellidos) AS cliente,
    m.nombre AS membresia,
    m.precio,
    mc.fecha_inicio,
    mc.fecha_fin,
    mc.estado,
    COALESCE(( SELECT sum(pg.monto) AS sum
           FROM pago pg
          WHERE pg.id_membresia_cliente = mc.id_membresia_cliente), 0::numeric) AS total_pagado,
    fn_saldo_membresia(mc.id_membresia_cliente) AS saldo_pendiente
   FROM membresia_cliente mc
     JOIN cliente c ON c.id_cliente = mc.id_cliente
     JOIN persona p ON p.id_persona = c.id_persona
     JOIN membresia m ON m.id_membresia = mc.id_membresia;

ALTER TABLE public.vw_clientes_membresias
    OWNER TO unc;

