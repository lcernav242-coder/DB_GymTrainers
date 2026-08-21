--
-- PostgreSQL database dump
--

\restrict Is1R8OVyySArgZkN5foFDBC4DgN31v3aPzhAqECQBYGbTud4lNLhhCuLlkuNdqw

-- Dumped from database version 18.6 (Ubuntu 18.6-1.pgdg22.04+2)
-- Dumped by pg_dump version 18.4

-- Started on 2026-08-20 22:53:38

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
-- TOC entry 228 (class 1259 OID 16468)
-- Name: persona; Type: TABLE; Schema: public; Owner: unc
--

CREATE TABLE public.persona (
    id_persona integer NOT NULL,
    dni character(8) NOT NULL,
    nombres character varying(60) NOT NULL,
    apellidos character varying(60) NOT NULL,
    telefono character varying(20),
    correo character varying(100),
    direccion character varying(150),
    fecha_nacimiento date,
    genero character(1),
    CONSTRAINT chk_persona_fecha CHECK ((fecha_nacimiento <= CURRENT_DATE)),
    CONSTRAINT chk_persona_genero CHECK ((genero = ANY (ARRAY['M'::bpchar, 'F'::bpchar, 'O'::bpchar])))
);


ALTER TABLE public.persona OWNER TO unc;

--
-- TOC entry 227 (class 1259 OID 16467)
-- Name: persona_id_persona_seq; Type: SEQUENCE; Schema: public; Owner: unc
--

ALTER TABLE public.persona ALTER COLUMN id_persona ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.persona_id_persona_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 3525 (class 0 OID 16468)
-- Dependencies: 228
-- Data for Name: persona; Type: TABLE DATA; Schema: public; Owner: unc
--

COPY public.persona (id_persona, dni, nombres, apellidos, telefono, correo, direccion, fecha_nacimiento, genero) FROM stdin;
1	12345678	Juan Carlos	García López	999888777	juan.garcia@email.com	\N	\N	\N
2	87654321	María Fernanda	Rodríguez Martínez	912345678	maria.rodriguez@email.com	\N	\N	\N
3	45678912	Carlos Alberto	Mendoza Silva	998877665	carlos.mendoza@email.com	\N	\N	\N
4	78912345	Ana Lucía	Torres Vargas	945612378	ana.torres@email.com	\N	\N	\N
5	32165498	Roberto José	Ramírez Castillo	967812345	roberto.ramirez@email.com	\N	\N	\N
6	65498732	Luisa María	Herrera Rojas	923456789	luisa.herrera@email.com	\N	\N	\N
7	98732165	Pedro Pablo	Sánchez Morales	956789123	pedro.sanchez@email.com	\N	\N	\N
8	15975346	Carmen Rosa	Díaz Flores	934567891	carmen.diaz@email.com	\N	\N	\N
9	75315948	Miguel Ángel	Vega Gutiérrez	978912345	miguel.vega@email.com	\N	\N	\N
10	48261597	Sofía Isabel	Castro Ramos	945678123	sofia.castro@email.com	\N	\N	\N
11	24681357	Antonella	Vargas Salazar	934567891	antonella.vargas@email.com	\N	\N	\N
12	13579246	Jerónimo	Mendoza Vargas	978912345	jeronimo.mendoza@email.com	\N	\N	\N
13	97531864	Mía	Castillo Herrera	945678123	mia.castillo@email.com	\N	\N	\N
14	86429753	Felipe	Ramos Díaz	912345678	felipe.ramos@email.com	\N	\N	\N
15	47583920	Ricardo	Villanueva Paredes	987123456	ricardo.villanueva@email.com	\N	\N	\N
16	58392047	Patricia	Huamán Quispe	976543210	patricia.huaman@email.com	\N	\N	\N
17	69204758	Fernando	Chávez Ríos	965432109	fernando.chavez@email.com	\N	\N	\N
18	70475839	Gloria	Espinoza Medina	954321098	gloria.espinoza@email.com	\N	\N	\N
19	81583920	Héctor	Zambrano Córdova	943210987	hector.zambrano@email.com	\N	\N	\N
20	92047583	Irene	Pacheco Salinas	932109876	irene.pacheco@email.com	\N	\N	\N
21	36475829	Elena	Suárez Castillo	710987654	elena.suarez@email.com	\N	\N	\N
22	25364758	Francisco	Terrazas Mendoza	709876543	francisco.terrazas@email.com	\N	\N	\N
23	14253647	Gabriela	Urrutia Santos	698765432	gabriela.urrutia@email.com	\N	\N	\N
24	45751158	Jaime	Llanos Bardales	956715390	jllanosb@unc.edu.pe	\N	\N	\N
25	61606798	Jhon emerson	Calua Teran	953987770	jhoncaluateran190@gmail.com	\N	\N	\N
26	74859612	Carlos	Mendoza Solis	987654321	cmendoza@gmail.com	\N	\N	\N
\.


--
-- TOC entry 3531 (class 0 OID 0)
-- Dependencies: 227
-- Name: persona_id_persona_seq; Type: SEQUENCE SET; Schema: public; Owner: unc
--

SELECT pg_catalog.setval('public.persona_id_persona_seq', 26, true);


--
-- TOC entry 3369 (class 2606 OID 16478)
-- Name: persona pk_persona; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.persona
    ADD CONSTRAINT pk_persona PRIMARY KEY (id_persona);


--
-- TOC entry 3371 (class 2606 OID 16482)
-- Name: persona uq_persona_correo; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.persona
    ADD CONSTRAINT uq_persona_correo UNIQUE (correo);


--
-- TOC entry 3373 (class 2606 OID 16480)
-- Name: persona uq_persona_dni; Type: CONSTRAINT; Schema: public; Owner: unc
--

ALTER TABLE ONLY public.persona
    ADD CONSTRAINT uq_persona_dni UNIQUE (dni);


-- Completed on 2026-08-20 22:53:40

--
-- PostgreSQL database dump complete
--

\unrestrict Is1R8OVyySArgZkN5foFDBC4DgN31v3aPzhAqECQBYGbTud4lNLhhCuLlkuNdqw

