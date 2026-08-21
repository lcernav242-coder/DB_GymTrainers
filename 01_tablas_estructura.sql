--
-- PostgreSQL database dump
--

\restrict EFEeUIqCa17s9onmO5zaq2mYZhaDyjDPFPoCCvMpxn9nWBidGX3eFr0haq9jhqD

-- Dumped from database version 18.6 (Ubuntu 18.6-1.pgdg22.04+2)
-- Dumped by pg_dump version 18.4

-- Started on 2026-08-20 22:48:49

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 256 (class 1259 OID 16760)
-- Name: asignacion_entrenador; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.asignacion_entrenador (
    id_asignacion integer NOT NULL,
    id_cliente integer NOT NULL,
    id_entrenador integer NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_fin date,
    estado character varying(20) DEFAULT 'Activa'::character varying,
    CONSTRAINT chk_asignacion_estado CHECK (((estado)::text = ANY ((ARRAY['Activa'::character varying, 'Finalizada'::character varying])::text[]))),
    CONSTRAINT chk_asignacion_fechas CHECK (((fecha_fin IS NULL) OR (fecha_fin >= fecha_inicio)))
);


ALTER TABLE public.asignacion_entrenador OWNER TO unc;

--
-- TOC entry 255 (class 1259 OID 16759)
-- Name: asignacion_entrenador_id_asignacion_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.asignacion_entrenador ALTER COLUMN id_asignacion ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.asignacion_entrenador_id_asignacion_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 248 (class 1259 OID 16671)
-- Name: asistencia; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.asistencia (
    id_asistencia integer NOT NULL,
    id_cliente integer NOT NULL,
    fecha_hora timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    tipo character varying(10) DEFAULT 'Ingreso'::character varying,
    CONSTRAINT chk_tipo_asistencia CHECK (((tipo)::text = ANY ((ARRAY['Ingreso'::character varying, 'Salida'::character varying])::text[])))
);


ALTER TABLE public.asistencia OWNER TO unc;

--
-- TOC entry 247 (class 1259 OID 16670)
-- Name: asistencia_id_asistencia_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.asistencia ALTER COLUMN id_asistencia ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.asistencia_id_asistencia_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 220 (class 1259 OID 16428)
-- Name: categoria_producto; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.categoria_producto (
    id_categoria integer NOT NULL,
    nombre character varying(40) NOT NULL,
    descripcion character varying(150)
);


ALTER TABLE public.categoria_producto OWNER TO unc;

--
-- TOC entry 219 (class 1259 OID 16427)
-- Name: categoria_producto_id_categoria_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.categoria_producto ALTER COLUMN id_categoria ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.categoria_producto_id_categoria_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 230 (class 1259 OID 16484)
-- Name: cliente; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.cliente (
    id_cliente integer NOT NULL,
    id_persona integer NOT NULL,
    fecha_registro date DEFAULT CURRENT_DATE NOT NULL,
    estado character varying(15) DEFAULT 'Activo'::character varying NOT NULL,
    observaciones character varying(200),
    CONSTRAINT chk_cliente_estado CHECK (((estado)::text = ANY ((ARRAY['Activo'::character varying, 'Inactivo'::character varying])::text[])))
);


ALTER TABLE public.cliente OWNER TO unc;

--
-- TOC entry 229 (class 1259 OID 16483)
-- Name: cliente_id_cliente_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.cliente ALTER COLUMN id_cliente ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cliente_id_cliente_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 244 (class 1259 OID 16621)
-- Name: compra; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.compra (
    id_compra integer NOT NULL,
    id_proveedor integer NOT NULL,
    id_empleado integer NOT NULL,
    fecha_compra timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    numero_comprobante character varying(30) NOT NULL,
    observaciones character varying(250)
);


ALTER TABLE public.compra OWNER TO unc;

--
-- TOC entry 243 (class 1259 OID 16620)
-- Name: compra_id_compra_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.compra ALTER COLUMN id_compra ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.compra_id_compra_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 252 (class 1259 OID 16707)
-- Name: detalle_compra; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.detalle_compra (
    id_detalle_compra integer NOT NULL,
    id_compra integer NOT NULL,
    id_producto integer NOT NULL,
    cantidad integer NOT NULL,
    precio_unitario numeric(10,2) NOT NULL,
    subtotal numeric(10,2) GENERATED ALWAYS AS (((cantidad)::numeric * precio_unitario)) STORED,
    CONSTRAINT chk_dc_cantidad CHECK ((cantidad > 0)),
    CONSTRAINT chk_dc_precio CHECK ((precio_unitario > (0)::numeric))
);


ALTER TABLE public.detalle_compra OWNER TO unc;

--
-- TOC entry 251 (class 1259 OID 16706)
-- Name: detalle_compra_id_detalle_compra_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.detalle_compra ALTER COLUMN id_detalle_compra ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.detalle_compra_id_detalle_compra_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 270 (class 1259 OID 16910)
-- Name: detalle_rutina; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.detalle_rutina (
    id_detalle_rutina integer NOT NULL,
    id_rutina integer NOT NULL,
    id_ejercicio integer NOT NULL,
    series integer NOT NULL,
    repeticiones integer NOT NULL,
    descanso_segundos integer NOT NULL,
    CONSTRAINT chk_descanso CHECK ((descanso_segundos >= 0)),
    CONSTRAINT chk_repeticiones CHECK ((repeticiones > 0)),
    CONSTRAINT chk_series CHECK ((series > 0))
);


ALTER TABLE public.detalle_rutina OWNER TO unc;

--
-- TOC entry 269 (class 1259 OID 16909)
-- Name: detalle_rutina_id_detalle_rutina_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.detalle_rutina ALTER COLUMN id_detalle_rutina ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.detalle_rutina_id_detalle_rutina_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 266 (class 1259 OID 16866)
-- Name: detalle_venta; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.detalle_venta (
    id_detalle_venta integer NOT NULL,
    id_venta integer NOT NULL,
    id_producto integer NOT NULL,
    cantidad integer NOT NULL,
    precio_unitario numeric(10,2) NOT NULL,
    subtotal numeric(10,2) GENERATED ALWAYS AS (((cantidad)::numeric * precio_unitario)) STORED,
    CONSTRAINT chk_dv_cantidad CHECK ((cantidad > 0))
);


ALTER TABLE public.detalle_venta OWNER TO unc;

--
-- TOC entry 265 (class 1259 OID 16865)
-- Name: detalle_venta_id_detalle_venta_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.detalle_venta ALTER COLUMN id_detalle_venta ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.detalle_venta_id_detalle_venta_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 234 (class 1259 OID 16521)
-- Name: ejercicio; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.ejercicio (
    id_ejercicio integer NOT NULL,
    id_grupo integer NOT NULL,
    nombre character varying(100) NOT NULL,
    descripcion character varying(300),
    nivel character varying(20) DEFAULT 'Intermedio'::character varying,
    CONSTRAINT chk_nivel CHECK (((nivel)::text = ANY ((ARRAY['Principiante'::character varying, 'Intermedio'::character varying, 'Avanzado'::character varying])::text[])))
);


ALTER TABLE public.ejercicio OWNER TO unc;

--
-- TOC entry 233 (class 1259 OID 16520)
-- Name: ejercicio_id_ejercicio_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.ejercicio ALTER COLUMN id_ejercicio ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.ejercicio_id_ejercicio_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 240 (class 1259 OID 16577)
-- Name: empleado; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.empleado (
    id_empleado integer NOT NULL,
    id_persona integer NOT NULL,
    id_rol integer NOT NULL,
    fecha_ingreso date NOT NULL,
    salario numeric(10,2) NOT NULL,
    estado character varying(15) DEFAULT 'Activo'::character varying NOT NULL,
    CONSTRAINT chk_empleado_estado CHECK (((estado)::text = ANY ((ARRAY['Activo'::character varying, 'Inactivo'::character varying])::text[]))),
    CONSTRAINT chk_empleado_salario CHECK ((salario > (0)::numeric))
);


ALTER TABLE public.empleado OWNER TO unc;

--
-- TOC entry 239 (class 1259 OID 16576)
-- Name: empleado_id_empleado_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.empleado ALTER COLUMN id_empleado ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.empleado_id_empleado_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 242 (class 1259 OID 16604)
-- Name: entrenador; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.entrenador (
    id_entrenador integer NOT NULL,
    id_empleado integer NOT NULL,
    especialidad character varying(100),
    certificacion character varying(150),
    anios_experiencia integer DEFAULT 0,
    CONSTRAINT chk_exp CHECK ((anios_experiencia >= 0))
);


ALTER TABLE public.entrenador OWNER TO unc;

--
-- TOC entry 241 (class 1259 OID 16603)
-- Name: entrenador_id_entrenador_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.entrenador ALTER COLUMN id_entrenador ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.entrenador_id_entrenador_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 250 (class 1259 OID 16688)
-- Name: equipo; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.equipo (
    id_equipo integer NOT NULL,
    id_compra integer NOT NULL,
    nombre character varying(80) NOT NULL,
    marca character varying(50),
    modelo character varying(50),
    numero_serie character varying(80),
    fecha_adquisicion date NOT NULL,
    estado character varying(20) DEFAULT 'Operativo'::character varying,
    CONSTRAINT chk_estado_equipo CHECK (((estado)::text = ANY ((ARRAY['Operativo'::character varying, 'Mantenimiento'::character varying, 'Fuera de Servicio'::character varying])::text[])))
);


ALTER TABLE public.equipo OWNER TO unc;

--
-- TOC entry 249 (class 1259 OID 16687)
-- Name: equipo_id_equipo_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.equipo ALTER COLUMN id_equipo ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.equipo_id_equipo_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 222 (class 1259 OID 16438)
-- Name: grupo_muscular; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.grupo_muscular (
    id_grupo integer NOT NULL,
    nombre character varying(40) NOT NULL,
    descripcion character varying(150)
);


ALTER TABLE public.grupo_muscular OWNER TO unc;

--
-- TOC entry 221 (class 1259 OID 16437)
-- Name: grupo_muscular_id_grupo_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.grupo_muscular ALTER COLUMN id_grupo ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.grupo_muscular_id_grupo_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 264 (class 1259 OID 16845)
-- Name: mantenimiento; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.mantenimiento (
    id_mantenimiento integer NOT NULL,
    id_equipo integer NOT NULL,
    id_empleado integer NOT NULL,
    fecha date NOT NULL,
    descripcion character varying(250),
    costo numeric(10,2),
    CONSTRAINT chk_costo CHECK ((costo >= (0)::numeric))
);


ALTER TABLE public.mantenimiento OWNER TO unc;

--
-- TOC entry 263 (class 1259 OID 16844)
-- Name: mantenimiento_id_mantenimiento_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.mantenimiento ALTER COLUMN id_mantenimiento ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.mantenimiento_id_mantenimiento_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 232 (class 1259 OID 16504)
-- Name: membresia; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.membresia (
    id_membresia integer NOT NULL,
    nombre character varying(50) NOT NULL,
    descripcion character varying(150),
    precio numeric(10,2) NOT NULL,
    duracion_dias integer NOT NULL,
    estado character varying(15) DEFAULT 'Activo'::character varying NOT NULL,
    CONSTRAINT chk_mem_dias CHECK ((duracion_dias > 0)),
    CONSTRAINT chk_mem_estado CHECK (((estado)::text = ANY ((ARRAY['Activo'::character varying, 'Inactivo'::character varying])::text[]))),
    CONSTRAINT chk_mem_precio CHECK ((precio > (0)::numeric))
);


ALTER TABLE public.membresia OWNER TO unc;

--
-- TOC entry 246 (class 1259 OID 16645)
-- Name: membresia_cliente; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.membresia_cliente (
    id_membresia_cliente integer NOT NULL,
    id_cliente integer NOT NULL,
    id_membresia integer NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_fin date NOT NULL,
    estado character varying(20) DEFAULT 'Activa'::character varying,
    saldo_pendiente numeric(10,2) DEFAULT 0,
    CONSTRAINT chk_estado_mc CHECK (((estado)::text = ANY ((ARRAY['Activa'::character varying, 'Vencida'::character varying, 'Suspendida'::character varying])::text[]))),
    CONSTRAINT chk_fechas CHECK ((fecha_fin > fecha_inicio)),
    CONSTRAINT chk_saldo CHECK ((saldo_pendiente >= (0)::numeric))
);


ALTER TABLE public.membresia_cliente OWNER TO unc;

--
-- TOC entry 245 (class 1259 OID 16644)
-- Name: membresia_cliente_id_membresia_cliente_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.membresia_cliente ALTER COLUMN id_membresia_cliente ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.membresia_cliente_id_membresia_cliente_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 231 (class 1259 OID 16503)
-- Name: membresia_id_membresia_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.membresia ALTER COLUMN id_membresia ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.membresia_id_membresia_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 268 (class 1259 OID 16891)
-- Name: movimiento_inventario; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.movimiento_inventario (
    id_movimiento integer NOT NULL,
    id_producto integer NOT NULL,
    fecha timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    tipo character varying(20) NOT NULL,
    cantidad integer NOT NULL,
    motivo character varying(120),
    CONSTRAINT chk_mi_cantidad CHECK ((cantidad > 0)),
    CONSTRAINT chk_tipo CHECK (((tipo)::text = ANY ((ARRAY['Ingreso'::character varying, 'Salida'::character varying, 'Ajuste'::character varying, 'Merma'::character varying])::text[])))
);


ALTER TABLE public.movimiento_inventario OWNER TO unc;

--
-- TOC entry 267 (class 1259 OID 16890)
-- Name: movimiento_inventario_id_movimiento_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.movimiento_inventario ALTER COLUMN id_movimiento ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.movimiento_inventario_id_movimiento_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 258 (class 1259 OID 16783)
-- Name: pago; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.pago (
    id_pago integer NOT NULL,
    id_membresia_cliente integer NOT NULL,
    id_metodo integer NOT NULL,
    fecha_pago timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    monto numeric(10,2) NOT NULL,
    observacion character varying(200),
    CONSTRAINT chk_monto CHECK ((monto > (0)::numeric))
);


ALTER TABLE public.pago OWNER TO unc;

--
-- TOC entry 257 (class 1259 OID 16782)
-- Name: pago_id_pago_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.pago ALTER COLUMN id_pago ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.pago_id_pago_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 238 (class 1259 OID 16554)
-- Name: producto; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.producto (
    id_producto integer NOT NULL,
    id_categoria integer NOT NULL,
    nombre character varying(100) NOT NULL,
    marca character varying(60),
    descripcion character varying(250),
    precio numeric(10,2) NOT NULL,
    stock_actual integer DEFAULT 0 NOT NULL,
    estado character varying(15) DEFAULT 'Activo'::character varying,
    CONSTRAINT chk_precio CHECK ((precio > (0)::numeric)),
    CONSTRAINT chk_producto_estado CHECK (((estado)::text = ANY ((ARRAY['Activo'::character varying, 'Inactivo'::character varying])::text[]))),
    CONSTRAINT chk_stock CHECK ((stock_actual >= 0))
);


ALTER TABLE public.producto OWNER TO unc;

--
-- TOC entry 237 (class 1259 OID 16553)
-- Name: producto_id_producto_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.producto ALTER COLUMN id_producto ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.producto_id_producto_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 226 (class 1259 OID 16458)
-- Name: rol_empleado; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.rol_empleado (
    id_rol integer NOT NULL,
    nombre character varying(40) NOT NULL,
    descripcion character varying(150)
);


ALTER TABLE public.rol_empleado OWNER TO unc;

--
-- TOC entry 225 (class 1259 OID 16457)
-- Name: rol_empleado_id_rol_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.rol_empleado ALTER COLUMN id_rol ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.rol_empleado_id_rol_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 260 (class 1259 OID 16806)
-- Name: rutina; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.rutina (
    id_rutina integer NOT NULL,
    id_cliente integer NOT NULL,
    id_entrenador integer NOT NULL,
    nombre character varying(80) NOT NULL,
    objetivo character varying(150),
    fecha_inicio date NOT NULL,
    fecha_fin date NOT NULL,
    estado character varying(20) DEFAULT 'Activa'::character varying,
    CONSTRAINT chk_rutina_estado CHECK (((estado)::text = ANY ((ARRAY['Activa'::character varying, 'Finalizada'::character varying, 'Suspendida'::character varying])::text[]))),
    CONSTRAINT chk_rutina_fechas CHECK ((fecha_fin >= fecha_inicio))
);


ALTER TABLE public.rutina OWNER TO unc;

--
-- TOC entry 259 (class 1259 OID 16805)
-- Name: rutina_id_rutina_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.rutina ALTER COLUMN id_rutina ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.rutina_id_rutina_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 262 (class 1259 OID 16831)
-- Name: seguimiento_progreso; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.seguimiento_progreso (
    id_seguimiento integer NOT NULL,
    id_cliente integer NOT NULL,
    fecha date NOT NULL,
    peso numeric(5,2),
    porcentaje_grasa numeric(5,2),
    masa_muscular numeric(5,2),
    observaciones character varying(300)
);


ALTER TABLE public.seguimiento_progreso OWNER TO unc;

--
-- TOC entry 261 (class 1259 OID 16830)
-- Name: seguimiento_progreso_id_seguimiento_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.seguimiento_progreso ALTER COLUMN id_seguimiento ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.seguimiento_progreso_id_seguimiento_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 272 (class 1259 OID 16940)
-- Name: stg_metodo_pago_sqlserver; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.stg_metodo_pago_sqlserver (
    nombre character varying(40),
    descripcion character varying(100)
);


ALTER TABLE public.stg_metodo_pago_sqlserver OWNER TO unc;

--
-- TOC entry 271 (class 1259 OID 16937)
-- Name: stg_persona_sqlserver; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.stg_persona_sqlserver (
    dni character varying(20),
    nombres character varying(100),
    apellidos character varying(100),
    telefono character varying(30),
    correo character varying(150)
);


ALTER TABLE public.stg_persona_sqlserver OWNER TO unc;

--
-- TOC entry 273 (class 1259 OID 16944)
-- Name: stg_proveedor_sqlserver; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.stg_proveedor_sqlserver (
    ruc character varying(11),
    razon_social character varying(120),
    telefono character varying(15),
    correo character varying(100),
    estado character varying(15)
);


ALTER TABLE public.stg_proveedor_sqlserver OWNER TO unc;

--
-- TOC entry 254 (class 1259 OID 16733)
-- Name: venta; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.venta (
    id_venta integer NOT NULL,
    id_cliente integer NOT NULL,
    id_empleado integer NOT NULL,
    id_metodo integer NOT NULL,
    fecha_venta timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.venta OWNER TO unc;

--
-- TOC entry 253 (class 1259 OID 16732)
-- Name: venta_id_venta_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.venta ALTER COLUMN id_venta ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.venta_id_venta_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 3474 (class 2606 OID 16771)
-- Name: asignacion_entrenador pk_asignacion_entrenador; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.asignacion_entrenador
    ADD CONSTRAINT pk_asignacion_entrenador PRIMARY KEY (id_asignacion);


--
-- TOC entry 3462 (class 2606 OID 16681)
-- Name: asistencia pk_asistencia; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.asistencia
    ADD CONSTRAINT pk_asistencia PRIMARY KEY (id_asistencia);


--
-- TOC entry 3418 (class 2606 OID 16434)
-- Name: categoria_producto pk_categoria_prod; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.categoria_producto
    ADD CONSTRAINT pk_categoria_prod PRIMARY KEY (id_categoria);


--
-- TOC entry 3430 (class 2606 OID 16495)
-- Name: cliente pk_cliente; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.cliente
    ADD CONSTRAINT pk_cliente PRIMARY KEY (id_cliente);


--
-- TOC entry 3454 (class 2606 OID 16631)
-- Name: compra pk_compra; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.compra
    ADD CONSTRAINT pk_compra PRIMARY KEY (id_compra);


--
-- TOC entry 3468 (class 2606 OID 16719)
-- Name: detalle_compra pk_detalle_compra; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.detalle_compra
    ADD CONSTRAINT pk_detalle_compra PRIMARY KEY (id_detalle_compra);


--
-- TOC entry 3491 (class 2606 OID 16923)
-- Name: detalle_rutina pk_detalle_rutina; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.detalle_rutina
    ADD CONSTRAINT pk_detalle_rutina PRIMARY KEY (id_detalle_rutina);


--
-- TOC entry 3484 (class 2606 OID 16877)
-- Name: detalle_venta pk_detalle_venta; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.detalle_venta
    ADD CONSTRAINT pk_detalle_venta PRIMARY KEY (id_detalle_venta);


--
-- TOC entry 3438 (class 2606 OID 16530)
-- Name: ejercicio pk_ejercicio; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.ejercicio
    ADD CONSTRAINT pk_ejercicio PRIMARY KEY (id_ejercicio);


--
-- TOC entry 3446 (class 2606 OID 16590)
-- Name: empleado pk_empleado; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.empleado
    ADD CONSTRAINT pk_empleado PRIMARY KEY (id_empleado);


--
-- TOC entry 3450 (class 2606 OID 16612)
-- Name: entrenador pk_entrenador; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.entrenador
    ADD CONSTRAINT pk_entrenador PRIMARY KEY (id_entrenador);


--
-- TOC entry 3464 (class 2606 OID 16698)
-- Name: equipo pk_equipo; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.equipo
    ADD CONSTRAINT pk_equipo PRIMARY KEY (id_equipo);


--
-- TOC entry 3422 (class 2606 OID 16444)
-- Name: grupo_muscular pk_grupo_muscular; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.grupo_muscular
    ADD CONSTRAINT pk_grupo_muscular PRIMARY KEY (id_grupo);


--
-- TOC entry 3482 (class 2606 OID 16854)
-- Name: mantenimiento pk_mantenimiento; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.mantenimiento
    ADD CONSTRAINT pk_mantenimiento PRIMARY KEY (id_mantenimiento);


--
-- TOC entry 3434 (class 2606 OID 16517)
-- Name: membresia pk_membresia; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.membresia
    ADD CONSTRAINT pk_membresia PRIMARY KEY (id_membresia);


--
-- TOC entry 3459 (class 2606 OID 16659)
-- Name: membresia_cliente pk_membresia_cliente; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.membresia_cliente
    ADD CONSTRAINT pk_membresia_cliente PRIMARY KEY (id_membresia_cliente);


--
-- TOC entry 3489 (class 2606 OID 16903)
-- Name: movimiento_inventario pk_movimiento_inventario; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.movimiento_inventario
    ADD CONSTRAINT pk_movimiento_inventario PRIMARY KEY (id_movimiento);


--
-- TOC entry 3476 (class 2606 OID 16794)
-- Name: pago pk_pago; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.pago
    ADD CONSTRAINT pk_pago PRIMARY KEY (id_pago);


--
-- TOC entry 3442 (class 2606 OID 16568)
-- Name: producto pk_producto; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.producto
    ADD CONSTRAINT pk_producto PRIMARY KEY (id_producto);


--
-- TOC entry 3426 (class 2606 OID 16464)
-- Name: rol_empleado pk_rol_empleado; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.rol_empleado
    ADD CONSTRAINT pk_rol_empleado PRIMARY KEY (id_rol);


--
-- TOC entry 3478 (class 2606 OID 16819)
-- Name: rutina pk_rutina; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.rutina
    ADD CONSTRAINT pk_rutina PRIMARY KEY (id_rutina);


--
-- TOC entry 3480 (class 2606 OID 16838)
-- Name: seguimiento_progreso pk_seguimiento_progreso; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.seguimiento_progreso
    ADD CONSTRAINT pk_seguimiento_progreso PRIMARY KEY (id_seguimiento);


--
-- TOC entry 3472 (class 2606 OID 16743)
-- Name: venta pk_venta; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.venta
    ADD CONSTRAINT pk_venta PRIMARY KEY (id_venta);


--
-- TOC entry 3420 (class 2606 OID 16436)
-- Name: categoria_producto uq_categoria; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.categoria_producto
    ADD CONSTRAINT uq_categoria UNIQUE (nombre);


--
-- TOC entry 3432 (class 2606 OID 16497)
-- Name: cliente uq_cliente_persona; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.cliente
    ADD CONSTRAINT uq_cliente_persona UNIQUE (id_persona);


--
-- TOC entry 3456 (class 2606 OID 16633)
-- Name: compra uq_compra_comprobante; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.compra
    ADD CONSTRAINT uq_compra_comprobante UNIQUE (numero_comprobante);


--
-- TOC entry 3470 (class 2606 OID 16721)
-- Name: detalle_compra uq_detalle_compra; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.detalle_compra
    ADD CONSTRAINT uq_detalle_compra UNIQUE (id_compra, id_producto);


--
-- TOC entry 3493 (class 2606 OID 16925)
-- Name: detalle_rutina uq_detalle_rutina; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.detalle_rutina
    ADD CONSTRAINT uq_detalle_rutina UNIQUE (id_rutina, id_ejercicio);


--
-- TOC entry 3486 (class 2606 OID 16879)
-- Name: detalle_venta uq_detalle_venta; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.detalle_venta
    ADD CONSTRAINT uq_detalle_venta UNIQUE (id_venta, id_producto);


--
-- TOC entry 3440 (class 2606 OID 16532)
-- Name: ejercicio uq_ejercicio; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.ejercicio
    ADD CONSTRAINT uq_ejercicio UNIQUE (nombre);


--
-- TOC entry 3448 (class 2606 OID 16592)
-- Name: empleado uq_empleado_persona; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.empleado
    ADD CONSTRAINT uq_empleado_persona UNIQUE (id_persona);


--
-- TOC entry 3452 (class 2606 OID 16614)
-- Name: entrenador uq_entrenador; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.entrenador
    ADD CONSTRAINT uq_entrenador UNIQUE (id_empleado);


--
-- TOC entry 3424 (class 2606 OID 16446)
-- Name: grupo_muscular uq_grupo; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.grupo_muscular
    ADD CONSTRAINT uq_grupo UNIQUE (nombre);


--
-- TOC entry 3436 (class 2606 OID 16519)
-- Name: membresia uq_membresia; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.membresia
    ADD CONSTRAINT uq_membresia UNIQUE (nombre);


--
-- TOC entry 3444 (class 2606 OID 16570)
-- Name: producto uq_producto; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.producto
    ADD CONSTRAINT uq_producto UNIQUE (nombre, marca);


--
-- TOC entry 3428 (class 2606 OID 16466)
-- Name: rol_empleado uq_rol_nombre; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.rol_empleado
    ADD CONSTRAINT uq_rol_nombre UNIQUE (nombre);


--
-- TOC entry 3466 (class 2606 OID 16700)
-- Name: equipo uq_serie; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.equipo
    ADD CONSTRAINT uq_serie UNIQUE (numero_serie);


--
-- TOC entry 3460 (class 1259 OID 16969)
-- Name: idx_asistencia_cliente_fecha; Type: INDEX; Schema: public; Owner: unc
--

CREATE INDEX idx_asistencia_cliente_fecha ON public.asistencia USING btree (id_cliente, fecha_hora DESC);


--
-- TOC entry 3457 (class 1259 OID 16968)
-- Name: idx_membresia_cliente_estado_fechas; Type: INDEX; Schema: public; Owner: unc
--

CREATE INDEX idx_membresia_cliente_estado_fechas ON public.membresia_cliente USING btree (estado, fecha_inicio, fecha_fin);


--
-- TOC entry 3487 (class 1259 OID 16970)
-- Name: idx_movimiento_producto_fecha; Type: INDEX; Schema: public; Owner: unc
--

CREATE INDEX idx_movimiento_producto_fecha ON public.movimiento_inventario USING btree (id_producto, fecha DESC);


--
-- TOC entry 3527 (class 2620 OID 16972)
-- Name: movimiento_inventario trg_actualizar_stock_movimiento; Type: TRIGGER; Schema: public; Owner: unc
--

CREATE TRIGGER trg_actualizar_stock_movimiento AFTER INSERT ON public.movimiento_inventario FOR EACH ROW EXECUTE FUNCTION public.fn_actualizar_stock_movimiento();


--
-- TOC entry 3526 (class 2620 OID 16976)
-- Name: mantenimiento trg_equipo_operativo_mantenimiento; Type: TRIGGER; Schema: public; Owner: unc
--

CREATE TRIGGER trg_equipo_operativo_mantenimiento AFTER INSERT ON public.mantenimiento FOR EACH ROW EXECUTE FUNCTION public.fn_equipo_operativo_mantenimiento();


--
-- TOC entry 3525 (class 2620 OID 16974)
-- Name: pago trg_validar_pago_membresia; Type: TRIGGER; Schema: public; Owner: unc
--

CREATE TRIGGER trg_validar_pago_membresia BEFORE INSERT ON public.pago FOR EACH ROW EXECUTE FUNCTION public.fn_validar_pago_membresia();


--
-- TOC entry 3511 (class 2606 OID 16772)
-- Name: asignacion_entrenador fk_asignacion_cliente; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.asignacion_entrenador
    ADD CONSTRAINT fk_asignacion_cliente FOREIGN KEY (id_cliente) REFERENCES public.cliente(id_cliente);


--
-- TOC entry 3512 (class 2606 OID 16777)
-- Name: asignacion_entrenador fk_asignacion_entrenador; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.asignacion_entrenador
    ADD CONSTRAINT fk_asignacion_entrenador FOREIGN KEY (id_entrenador) REFERENCES public.entrenador(id_entrenador);


--
-- TOC entry 3504 (class 2606 OID 16682)
-- Name: asistencia fk_asistencia_cliente; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.asistencia
    ADD CONSTRAINT fk_asistencia_cliente FOREIGN KEY (id_cliente) REFERENCES public.cliente(id_cliente);


--
-- TOC entry 3494 (class 2606 OID 16498)
-- Name: cliente fk_cliente_persona; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.cliente
    ADD CONSTRAINT fk_cliente_persona FOREIGN KEY (id_persona) REFERENCES public.persona(id_persona);


--
-- TOC entry 3500 (class 2606 OID 16639)
-- Name: compra fk_compra_empleado; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.compra
    ADD CONSTRAINT fk_compra_empleado FOREIGN KEY (id_empleado) REFERENCES public.empleado(id_empleado);


--
-- TOC entry 3501 (class 2606 OID 16634)
-- Name: compra fk_compra_proveedor; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.compra
    ADD CONSTRAINT fk_compra_proveedor FOREIGN KEY (id_proveedor) REFERENCES public.proveedor(id_proveedor);


--
-- TOC entry 3506 (class 2606 OID 16722)
-- Name: detalle_compra fk_det_compra; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.detalle_compra
    ADD CONSTRAINT fk_det_compra FOREIGN KEY (id_compra) REFERENCES public.compra(id_compra) ON DELETE CASCADE;


--
-- TOC entry 3507 (class 2606 OID 16727)
-- Name: detalle_compra fk_det_producto; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.detalle_compra
    ADD CONSTRAINT fk_det_producto FOREIGN KEY (id_producto) REFERENCES public.producto(id_producto);


--
-- TOC entry 3523 (class 2606 OID 16931)
-- Name: detalle_rutina fk_dr_ejercicio; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.detalle_rutina
    ADD CONSTRAINT fk_dr_ejercicio FOREIGN KEY (id_ejercicio) REFERENCES public.ejercicio(id_ejercicio);


--
-- TOC entry 3524 (class 2606 OID 16926)
-- Name: detalle_rutina fk_dr_rutina; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.detalle_rutina
    ADD CONSTRAINT fk_dr_rutina FOREIGN KEY (id_rutina) REFERENCES public.rutina(id_rutina) ON DELETE CASCADE;


--
-- TOC entry 3520 (class 2606 OID 16885)
-- Name: detalle_venta fk_dv_producto; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.detalle_venta
    ADD CONSTRAINT fk_dv_producto FOREIGN KEY (id_producto) REFERENCES public.producto(id_producto);


--
-- TOC entry 3521 (class 2606 OID 16880)
-- Name: detalle_venta fk_dv_venta; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.detalle_venta
    ADD CONSTRAINT fk_dv_venta FOREIGN KEY (id_venta) REFERENCES public.venta(id_venta) ON DELETE CASCADE;


--
-- TOC entry 3495 (class 2606 OID 16533)
-- Name: ejercicio fk_ejercicio_grupo; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.ejercicio
    ADD CONSTRAINT fk_ejercicio_grupo FOREIGN KEY (id_grupo) REFERENCES public.grupo_muscular(id_grupo);


--
-- TOC entry 3497 (class 2606 OID 16593)
-- Name: empleado fk_empleado_persona; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.empleado
    ADD CONSTRAINT fk_empleado_persona FOREIGN KEY (id_persona) REFERENCES public.persona(id_persona);


--
-- TOC entry 3498 (class 2606 OID 16598)
-- Name: empleado fk_empleado_rol; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.empleado
    ADD CONSTRAINT fk_empleado_rol FOREIGN KEY (id_rol) REFERENCES public.rol_empleado(id_rol);


--
-- TOC entry 3499 (class 2606 OID 16615)
-- Name: entrenador fk_entrenador_empleado; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.entrenador
    ADD CONSTRAINT fk_entrenador_empleado FOREIGN KEY (id_empleado) REFERENCES public.empleado(id_empleado);


--
-- TOC entry 3505 (class 2606 OID 16701)
-- Name: equipo fk_equipo_compra; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.equipo
    ADD CONSTRAINT fk_equipo_compra FOREIGN KEY (id_compra) REFERENCES public.compra(id_compra);


--
-- TOC entry 3518 (class 2606 OID 16860)
-- Name: mantenimiento fk_mantenimiento_empleado; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.mantenimiento
    ADD CONSTRAINT fk_mantenimiento_empleado FOREIGN KEY (id_empleado) REFERENCES public.empleado(id_empleado);


--
-- TOC entry 3519 (class 2606 OID 16855)
-- Name: mantenimiento fk_mantenimiento_equipo; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.mantenimiento
    ADD CONSTRAINT fk_mantenimiento_equipo FOREIGN KEY (id_equipo) REFERENCES public.equipo(id_equipo);


--
-- TOC entry 3502 (class 2606 OID 16660)
-- Name: membresia_cliente fk_mc_cliente; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.membresia_cliente
    ADD CONSTRAINT fk_mc_cliente FOREIGN KEY (id_cliente) REFERENCES public.cliente(id_cliente);


--
-- TOC entry 3503 (class 2606 OID 16665)
-- Name: membresia_cliente fk_mc_membresia; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.membresia_cliente
    ADD CONSTRAINT fk_mc_membresia FOREIGN KEY (id_membresia) REFERENCES public.membresia(id_membresia);


--
-- TOC entry 3522 (class 2606 OID 16904)
-- Name: movimiento_inventario fk_movimiento_producto; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.movimiento_inventario
    ADD CONSTRAINT fk_movimiento_producto FOREIGN KEY (id_producto) REFERENCES public.producto(id_producto);


--
-- TOC entry 3513 (class 2606 OID 16795)
-- Name: pago fk_pago_membresia; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.pago
    ADD CONSTRAINT fk_pago_membresia FOREIGN KEY (id_membresia_cliente) REFERENCES public.membresia_cliente(id_membresia_cliente);


--
-- TOC entry 3514 (class 2606 OID 16800)
-- Name: pago fk_pago_metodo; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.pago
    ADD CONSTRAINT fk_pago_metodo FOREIGN KEY (id_metodo) REFERENCES public.metodo_pago(id_metodo);


--
-- TOC entry 3496 (class 2606 OID 16571)
-- Name: producto fk_producto_categoria; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.producto
    ADD CONSTRAINT fk_producto_categoria FOREIGN KEY (id_categoria) REFERENCES public.categoria_producto(id_categoria);


--
-- TOC entry 3515 (class 2606 OID 16820)
-- Name: rutina fk_rutina_cliente; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.rutina
    ADD CONSTRAINT fk_rutina_cliente FOREIGN KEY (id_cliente) REFERENCES public.cliente(id_cliente);


--
-- TOC entry 3516 (class 2606 OID 16825)
-- Name: rutina fk_rutina_entrenador; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.rutina
    ADD CONSTRAINT fk_rutina_entrenador FOREIGN KEY (id_entrenador) REFERENCES public.entrenador(id_entrenador);


--
-- TOC entry 3517 (class 2606 OID 16839)
-- Name: seguimiento_progreso fk_seguimiento_cliente; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.seguimiento_progreso
    ADD CONSTRAINT fk_seguimiento_cliente FOREIGN KEY (id_cliente) REFERENCES public.cliente(id_cliente);


--
-- TOC entry 3508 (class 2606 OID 16744)
-- Name: venta fk_venta_cliente; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.venta
    ADD CONSTRAINT fk_venta_cliente FOREIGN KEY (id_cliente) REFERENCES public.cliente(id_cliente);


--
-- TOC entry 3509 (class 2606 OID 16749)
-- Name: venta fk_venta_empleado; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.venta
    ADD CONSTRAINT fk_venta_empleado FOREIGN KEY (id_empleado) REFERENCES public.empleado(id_empleado);


--
-- TOC entry 3510 (class 2606 OID 16754)
-- Name: venta fk_venta_metodo; Type: FK CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.venta
    ADD CONSTRAINT fk_venta_metodo FOREIGN KEY (id_metodo) REFERENCES public.metodo_pago(id_metodo);


-- Completed on 2026-08-20 22:48:51

--
-- PostgreSQL database dump complete
--

\unrestrict EFEeUIqCa17s9onmO5zaq2mYZhaDyjDPFPoCCvMpxn9nWBidGX3eFr0haq9jhqD

