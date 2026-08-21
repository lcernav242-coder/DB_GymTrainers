--
-- PostgreSQL database dump
--

\restrict aztO1egiJxpNC5UcHWXGfZXHYZpZHO8A4hRo2zcKurWIXzZLQvALD1FFVGCh9rv

-- Dumped from database version 18.6 (Ubuntu 18.6-1.pgdg22.04+2)
-- Dumped by pg_dump version 18.4

-- Started on 2026-08-20 22:54:42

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
-- TOC entry 236 (class 1259 OID 16539)
-- Name: proveedor; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.proveedor (
    id_proveedor integer NOT NULL,
    ruc character(11) NOT NULL,
    razon_social character varying(120) NOT NULL,
    telefono character varying(15),
    correo character varying(100),
    direccion character varying(150),
    estado character varying(15) DEFAULT 'Activo'::character varying,
    CONSTRAINT chk_proveedor_estado CHECK (((estado)::text = ANY ((ARRAY['Activo'::character varying, 'Inactivo'::character varying])::text[])))
);


ALTER TABLE public.proveedor OWNER TO unc;

--
-- TOC entry 235 (class 1259 OID 16538)
-- Name: proveedor_id_proveedor_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.proveedor ALTER COLUMN id_proveedor ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.proveedor_id_proveedor_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 3525 (class 0 OID 16539)
-- Dependencies: 236
-- Data for Name: proveedor; Type: TABLE DATA; Schema: public; Owner: unc
--

COPY public.proveedor (id_proveedor, ruc, razon_social, telefono, correo, direccion, estado) FROM stdin;
1	20123456789	INVERSIONES GARCÍA SAC	01-2345678	contacto@garciainversiones.com	\N	Activo
2	20987654321	COMERCIALIZADORA RODRÍGUEZ EIRL	01-8765432	ventas@rodriguezcomercial.com	\N	Activo
3	20456789123	CONSTRUCTORA MENDOZA SA	01-4567891	info@mendozaconstructores.com	\N	Activo
4	20789123456	TECNOLOGÍA TORRES SRL	01-7891234	soporte@torrestech.com	\N	Activo
5	20321654987	IMPORTADORA RAMÍGUEZ SAC	01-3216549	compras@ramiimport.com	\N	Activo
6	20654987321	DISTRIBUIDORA HERRERA EIRL	01-6549873	logistica@herreradistribuciones.com	\N	Activo
7	20987321654	SERVICIOS SÁNCHEZ SA	01-9873216	admin@sanchezservicios.com	\N	Activo
8	20159753468	TRANSPORTES DÍAZ SRL	01-1597534	operaciones@diaztransport.com	\N	Activo
9	20753159482	AGROINDUSTRIAL VEGA SAC	01-7531594	ventas@vegaagro.com	\N	Activo
10	20482615973	TEXTIL CASTRO EIRL	01-4826159	produccion@castrotextiles.com	\N	Activo
11	15123456789	MINERA VARGAS SA	01-1234567	operaciones@vargasmining.com	\N	Activo
12	15987654321	RESTAURANTE MORALES SRL	01-9876543	reservas@moralesgourmet.com	\N	Activo
13	15456789123	HOTELERA ROJAS SAC	01-4567891	reservas@rojashotels.com	\N	Activo
14	15789123456	FARMACÉUTICA TORRES EIRL	01-7891234	distribucion@torrespharma.com	\N	Activo
15	15321654987	LOGÍSTICA RAMÍREZ SA	01-3216549	clientes@ramirezlogistics.com	\N	Activo
16	20222333445	CONSTRUCTORA HUAMÁN EIRL	01-2223334	proyectos@huamanbuilders.com	\N	Activo
17	20333444556	TECNOLOGÍA CHÁVEZ SAC	01-3334445	soporte@chaveztech.com	\N	Activo
18	20444555667	IMPORTADORA ESPINOZA SRL	01-4445556	compras@espinozaimports.com	\N	Activo
19	20555666778	TRANSPORTES ZAMBRANO SA	01-5556667	operaciones@zambranologistics.com	\N	Activo
20	20666777889	MINERA OCAMPO SA	01-6667778	operaciones@ocampomining.com	\N	Activo
21	20777888990	RESTAURANTE DÁVILA SAC	01-7778889	reservas@davilagourmet.com	\N	Activo
22	20888999001	FARMACÉUTICA ESTRADA EIRL	01-8889990	distribucion@estradapharma.com	\N	Activo
\.


--
-- TOC entry 3531 (class 0 OID 0)
-- Dependencies: 235
-- Name: proveedor_id_proveedor_seq; Type: SEQUENCE SET; Schema: public; Owner: unc
--

SELECT pg_catalog.setval('public.proveedor_id_proveedor_seq', 22, true);


--
-- TOC entry 3369 (class 2606 OID 16548)
-- Name: proveedor pk_proveedor; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.proveedor
    ADD CONSTRAINT pk_proveedor PRIMARY KEY (id_proveedor);


--
-- TOC entry 3371 (class 2606 OID 16552)
-- Name: proveedor uq_proveedor_correo; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.proveedor
    ADD CONSTRAINT uq_proveedor_correo UNIQUE (correo);


--
-- TOC entry 3373 (class 2606 OID 16550)
-- Name: proveedor uq_proveedor_ruc; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.proveedor
    ADD CONSTRAINT uq_proveedor_ruc UNIQUE (ruc);


-- Completed on 2026-08-20 22:54:43

--
-- PostgreSQL database dump complete
--

\unrestrict aztO1egiJxpNC5UcHWXGfZXHYZpZHO8A4hRo2zcKurWIXzZLQvALD1FFVGCh9rv

