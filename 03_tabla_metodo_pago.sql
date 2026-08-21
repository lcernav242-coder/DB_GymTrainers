--
-- PostgreSQL database dump
--

\restrict Uqmep1wIGxxxDzuLfPIkwyyyIXFewBA8tdGfnGZjbZ48tPuX3SEwR9ovxjGCtv3

-- Dumped from database version 18.6 (Ubuntu 18.6-1.pgdg22.04+2)
-- Dumped by pg_dump version 18.4

-- Started on 2026-08-20 22:54:14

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
-- TOC entry 224 (class 1259 OID 16448)
-- Name: metodo_pago; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.metodo_pago (
    id_metodo integer NOT NULL,
    nombre character varying(40) NOT NULL,
    descripcion character varying(100)
);


ALTER TABLE public.metodo_pago OWNER TO unc;

--
-- TOC entry 223 (class 1259 OID 16447)
-- Name: metodo_pago_id_metodo_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.metodo_pago ALTER COLUMN id_metodo ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.metodo_pago_id_metodo_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 3521 (class 0 OID 16448)
-- Dependencies: 224
-- Data for Name: metodo_pago; Type: TABLE DATA; Schema: public; Owner: unc
--

COPY public.metodo_pago (id_metodo, nombre, descripcion) FROM stdin;
1	American Express	Tipo: tarjeta | Comisión: 4.00% | Estado: activo
2	Bitcoin	Tipo: billetera_digital | Comisión: 2.00% | Estado: activo
3	Cheque	Tipo: transferencia | Comisión: 2.00% | Estado: activo
4	Depósito Bancario	Tipo: transferencia | Comisión: 1.00% | Estado: activo
5	Efectivo Dólares	Tipo: efectivo | Comisión: 0.00% | Estado: activo
6	Efectivo Soles	Tipo: efectivo | Comisión: 0.00% | Estado: activo
7	Mastercard	Tipo: tarjeta | Comisión: 3.50% | Estado: activo
8	MoneyGram	Tipo: transferencia | Comisión: 5.50% | Estado: activo
9	PayPal	Tipo: billetera_digital | Comisión: 4.50% | Estado: activo
10	Plin	Tipo: billetera_digital | Comisión: 1.00% | Estado: activo
11	Tarjeta de Débito	Tipo: tarjeta | Comisión: 2.50% | Estado: activo
12	Transferencia Bancaria	Tipo: transferencia | Comisión: 1.50% | Estado: activo
13	Visa	Tipo: tarjeta | Comisión: 3.50% | Estado: activo
14	Western Union	Tipo: transferencia | Comisión: 5.00% | Estado: activo
15	Yape	Tipo: billetera_digital | Comisión: 1.00% | Estado: activo
\.


--
-- TOC entry 3527 (class 0 OID 0)
-- Dependencies: 223
-- Name: metodo_pago_id_metodo_seq; Type: SEQUENCE SET; Schema: public; Owner: unc
--

SELECT pg_catalog.setval('public.metodo_pago_id_metodo_seq', 15, true);


--
-- TOC entry 3367 (class 2606 OID 16454)
-- Name: metodo_pago pk_metodo_pago; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.metodo_pago
    ADD CONSTRAINT pk_metodo_pago PRIMARY KEY (id_metodo);


--
-- TOC entry 3369 (class 2606 OID 16456)
-- Name: metodo_pago uq_metodo; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.metodo_pago
    ADD CONSTRAINT uq_metodo UNIQUE (nombre);


-- Completed on 2026-08-20 22:54:15

--
-- PostgreSQL database dump complete
--

\unrestrict Uqmep1wIGxxxDzuLfPIkwyyyIXFewBA8tdGfnGZjbZ48tPuX3SEwR9ovxjGCtv3

