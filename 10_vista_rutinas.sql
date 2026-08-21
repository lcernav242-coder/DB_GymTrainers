-- View: public.vw_rutinas_clientes

-- DROP VIEW public.vw_rutinas_clientes;

CREATE OR REPLACE VIEW public.vw_rutinas_clientes
 AS
 SELECT r.id_rutina,
    r.nombre AS rutina,
    concat_ws(' '::text, pc.nombres, pc.apellidos) AS cliente,
    pc.dni AS dni_cliente,
    concat_ws(' '::text, pe.nombres, pe.apellidos) AS entrenador,
    en.especialidad,
    r.objetivo,
    r.fecha_inicio,
    r.fecha_fin,
    r.estado,
    ( SELECT count(*) AS count
           FROM detalle_rutina dr
          WHERE dr.id_rutina = r.id_rutina) AS cantidad_ejercicios
   FROM rutina r
     JOIN cliente c ON c.id_cliente = r.id_cliente
     JOIN persona pc ON pc.id_persona = c.id_persona
     JOIN entrenador en ON en.id_entrenador = r.id_entrenador
     JOIN empleado em ON em.id_empleado = en.id_empleado
     JOIN persona pe ON pe.id_persona = em.id_persona;

ALTER TABLE public.vw_rutinas_clientes
    OWNER TO unc;

