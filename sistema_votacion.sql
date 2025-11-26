--
-- PostgreSQL database dump
--

\restrict 2zWRnK0YOwUaw7PQRf3H8MJfVE49HlcRqay8Xhf63xhmdHfMrpCQU1krZ2YTHsa

-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0

-- Started on 2025-11-17 20:51:19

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
-- TOC entry 224 (class 1259 OID 24954)
-- Name: categorias; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categorias (
    id integer NOT NULL,
    evento_id integer,
    nombre character varying(100) NOT NULL,
    puntaje_maximo integer DEFAULT 10
);


ALTER TABLE public.categorias OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 24953)
-- Name: categorias_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categorias_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categorias_id_seq OWNER TO postgres;

--
-- TOC entry 5083 (class 0 OID 0)
-- Dependencies: 223
-- Name: categorias_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categorias_id_seq OWNED BY public.categorias.id;


--
-- TOC entry 230 (class 1259 OID 25011)
-- Name: estado_votacion_jurado; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estado_votacion_jurado (
    id integer NOT NULL,
    jurado_id integer,
    evento_id integer,
    completado boolean DEFAULT false
);


ALTER TABLE public.estado_votacion_jurado OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 25010)
-- Name: estado_votacion_jurado_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.estado_votacion_jurado_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.estado_votacion_jurado_id_seq OWNER TO postgres;

--
-- TOC entry 5084 (class 0 OID 0)
-- Dependencies: 229
-- Name: estado_votacion_jurado_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.estado_votacion_jurado_id_seq OWNED BY public.estado_votacion_jurado.id;


--
-- TOC entry 222 (class 1259 OID 24940)
-- Name: eventos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.eventos (
    id integer NOT NULL,
    nombre character varying(255) NOT NULL,
    fecha date NOT NULL,
    descripcion text,
    estado character varying(20) DEFAULT 'Activo'::character varying,
    CONSTRAINT eventos_estado_check CHECK (((estado)::text = ANY ((ARRAY['Activo'::character varying, 'Cerrado'::character varying])::text[])))
);


ALTER TABLE public.eventos OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 24939)
-- Name: eventos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.eventos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.eventos_id_seq OWNER TO postgres;

--
-- TOC entry 5085 (class 0 OID 0)
-- Dependencies: 221
-- Name: eventos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.eventos_id_seq OWNED BY public.eventos.id;


--
-- TOC entry 226 (class 1259 OID 24969)
-- Name: participantes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.participantes (
    id integer NOT NULL,
    evento_id integer,
    nombre character varying(100) NOT NULL,
    foto character varying(255),
    representante character varying(100),
    edad integer,
    descripcion text
);


ALTER TABLE public.participantes OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 24968)
-- Name: participantes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.participantes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.participantes_id_seq OWNER TO postgres;

--
-- TOC entry 5086 (class 0 OID 0)
-- Dependencies: 225
-- Name: participantes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.participantes_id_seq OWNED BY public.participantes.id;


--
-- TOC entry 220 (class 1259 OID 24925)
-- Name: usuarios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuarios (
    id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    correo character varying(100) NOT NULL,
    "contraseña" character varying(255) NOT NULL,
    rol character varying(20) NOT NULL,
    CONSTRAINT usuarios_rol_check CHECK (((rol)::text = ANY ((ARRAY['admin'::character varying, 'jurado'::character varying])::text[])))
);


ALTER TABLE public.usuarios OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 24924)
-- Name: usuarios_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuarios_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuarios_id_seq OWNER TO postgres;

--
-- TOC entry 5087 (class 0 OID 0)
-- Dependencies: 219
-- Name: usuarios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuarios_id_seq OWNED BY public.usuarios.id;


--
-- TOC entry 228 (class 1259 OID 24985)
-- Name: votos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.votos (
    id integer NOT NULL,
    jurado_id integer,
    participante_id integer,
    categoria_id integer,
    puntaje integer,
    fecha_voto timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT votos_puntaje_check CHECK (((puntaje >= 1) AND (puntaje <= 10)))
);


ALTER TABLE public.votos OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 24984)
-- Name: votos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.votos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.votos_id_seq OWNER TO postgres;

--
-- TOC entry 5088 (class 0 OID 0)
-- Dependencies: 227
-- Name: votos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.votos_id_seq OWNED BY public.votos.id;


--
-- TOC entry 4884 (class 2604 OID 24957)
-- Name: categorias id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categorias ALTER COLUMN id SET DEFAULT nextval('public.categorias_id_seq'::regclass);


--
-- TOC entry 4889 (class 2604 OID 25014)
-- Name: estado_votacion_jurado id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado_votacion_jurado ALTER COLUMN id SET DEFAULT nextval('public.estado_votacion_jurado_id_seq'::regclass);


--
-- TOC entry 4882 (class 2604 OID 24943)
-- Name: eventos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.eventos ALTER COLUMN id SET DEFAULT nextval('public.eventos_id_seq'::regclass);


--
-- TOC entry 4886 (class 2604 OID 24972)
-- Name: participantes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.participantes ALTER COLUMN id SET DEFAULT nextval('public.participantes_id_seq'::regclass);


--
-- TOC entry 4881 (class 2604 OID 24928)
-- Name: usuarios id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios ALTER COLUMN id SET DEFAULT nextval('public.usuarios_id_seq'::regclass);


--
-- TOC entry 4887 (class 2604 OID 24988)
-- Name: votos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.votos ALTER COLUMN id SET DEFAULT nextval('public.votos_id_seq'::regclass);


--
-- TOC entry 5071 (class 0 OID 24954)
-- Dependencies: 224
-- Data for Name: categorias; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categorias (id, evento_id, nombre, puntaje_maximo) FROM stdin;
10	10	Elegancia	10
11	10	Simpatia	10
12	10	Vestimenta	10
13	10	Baile	10
14	10	Habilidad	10
\.


--
-- TOC entry 5077 (class 0 OID 25011)
-- Dependencies: 230
-- Data for Name: estado_votacion_jurado; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estado_votacion_jurado (id, jurado_id, evento_id, completado) FROM stdin;
\.


--
-- TOC entry 5069 (class 0 OID 24940)
-- Dependencies: 222
-- Data for Name: eventos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.eventos (id, nombre, fecha, descripcion, estado) FROM stdin;
10	Elección Paisana Estudiantil	2025-11-07	En la Escuela Provincial de Artes N1 "Medardo Pantoja", una vez el año es tradición celebrar una elección donde se escogerá a una representante que manifieste la cultura de los gauchos.	Cerrado
\.


--
-- TOC entry 5073 (class 0 OID 24969)
-- Dependencies: 226
-- Data for Name: participantes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.participantes (id, evento_id, nombre, foto, representante, edad, descripcion) FROM stdin;
9	10	Jazmín Castro	\N	5to 1ra	17	Me gusta mucho participar en las actividades culturales del colegio, sobre todo cuando hay bailes folclóricos o celebraciones jujeñas. Disfruto aprender más sobre nuestras costumbres, hacer artesanías y compartir en comunidad. También me encanta la música del norte y los momentos de fiesta y unión que representan nuestra cultura.
10	10	Daiana Andrea Balconte	participante_10_1763410724.jpg	5to 1ra	17	Mi gran hobby del corazón es honrar la tradición y el legado de mi abuelo, cuya guitarra marcó el ritmo de mi corazón. ¡En cada paso y en cada nota llevo mi tierra!".♥
11	10	Juliana Coca	participante_10_1763410770.jpg	3ro 4ta	15	Me gusta la música, el baile y todo lo relacionado con la expresión libre y creativa. Me gusta participar en eventos y actividades donde pueda expresarme de otra manera
\.


--
-- TOC entry 5067 (class 0 OID 24925)
-- Dependencies: 220
-- Data for Name: usuarios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuarios (id, nombre, correo, "contraseña", rol) FROM stdin;
1	Administrador Principal	admin@test.com	admin123	admin
10	Estrada José Luis	jurado1@epa.com	jurado1234	jurado
11	Pardo Néstor Horacio	jurado2@epa.com	jurado1234	jurado
12	Zerpa Miguel Ángel	jurado3@epa.com	jurado1234	jurado
\.


--
-- TOC entry 5075 (class 0 OID 24985)
-- Dependencies: 228
-- Data for Name: votos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.votos (id, jurado_id, participante_id, categoria_id, puntaje, fecha_voto) FROM stdin;
25	10	10	13	8	2025-11-17 17:24:59.290503
26	10	10	10	7	2025-11-17 17:24:59.290503
27	10	10	14	7	2025-11-17 17:24:59.290503
28	10	10	11	9	2025-11-17 17:24:59.290503
29	10	10	12	6	2025-11-17 17:24:59.290503
30	10	9	13	8	2025-11-17 17:25:37.478322
31	10	9	10	8	2025-11-17 17:25:37.478322
32	10	9	14	5	2025-11-17 17:25:37.478322
33	10	9	11	8	2025-11-17 17:25:37.478322
34	10	9	12	10	2025-11-17 17:25:37.478322
35	10	11	13	9	2025-11-17 17:26:50.586406
36	10	11	10	9	2025-11-17 17:26:50.586406
37	10	11	14	7	2025-11-17 17:26:50.586406
38	10	11	11	7	2025-11-17 17:26:50.586406
39	10	11	12	10	2025-11-17 17:26:50.586406
40	11	10	13	8	2025-11-17 17:27:37.72501
41	11	10	10	8	2025-11-17 17:27:37.72501
42	11	10	14	8	2025-11-17 17:27:37.72501
43	11	10	11	8	2025-11-17 17:27:37.72501
44	11	10	12	7	2025-11-17 17:27:37.72501
45	11	9	13	8	2025-11-17 17:43:07.513047
46	11	9	10	9	2025-11-17 17:43:07.513047
47	11	9	14	8	2025-11-17 17:43:07.513047
48	11	9	11	8	2025-11-17 17:43:07.513047
49	11	9	12	8	2025-11-17 17:43:07.513047
50	11	11	13	9	2025-11-17 17:46:38.329328
51	11	11	10	9	2025-11-17 17:46:38.329328
52	11	11	14	9	2025-11-17 17:46:38.329328
53	11	11	11	9	2025-11-17 17:46:38.329328
54	11	11	12	9	2025-11-17 17:46:38.329328
55	12	10	13	8	2025-11-17 17:47:35.504897
56	12	10	10	8	2025-11-17 17:47:35.504897
57	12	10	14	7	2025-11-17 17:47:35.504897
58	12	10	11	9	2025-11-17 17:47:35.504897
59	12	10	12	8	2025-11-17 17:47:35.504897
60	12	9	13	8	2025-11-17 17:47:50.838716
61	12	9	10	9	2025-11-17 17:47:50.838716
62	12	9	14	8	2025-11-17 17:47:50.838716
63	12	9	11	9	2025-11-17 17:47:50.838716
64	12	9	12	9	2025-11-17 17:47:50.838716
65	12	11	13	9	2025-11-17 17:48:02.479214
66	12	11	10	9	2025-11-17 17:48:02.479214
67	12	11	14	9	2025-11-17 17:48:02.479214
68	12	11	11	9	2025-11-17 17:48:02.479214
69	12	11	12	9	2025-11-17 17:48:02.479214
\.


--
-- TOC entry 5089 (class 0 OID 0)
-- Dependencies: 223
-- Name: categorias_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categorias_id_seq', 14, true);


--
-- TOC entry 5090 (class 0 OID 0)
-- Dependencies: 229
-- Name: estado_votacion_jurado_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.estado_votacion_jurado_id_seq', 1, false);


--
-- TOC entry 5091 (class 0 OID 0)
-- Dependencies: 221
-- Name: eventos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.eventos_id_seq', 11, true);


--
-- TOC entry 5092 (class 0 OID 0)
-- Dependencies: 225
-- Name: participantes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.participantes_id_seq', 11, true);


--
-- TOC entry 5093 (class 0 OID 0)
-- Dependencies: 219
-- Name: usuarios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuarios_id_seq', 12, true);


--
-- TOC entry 5094 (class 0 OID 0)
-- Dependencies: 227
-- Name: votos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.votos_id_seq', 69, true);


--
-- TOC entry 4901 (class 2606 OID 24962)
-- Name: categorias categorias_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categorias
    ADD CONSTRAINT categorias_pkey PRIMARY KEY (id);


--
-- TOC entry 4909 (class 2606 OID 25020)
-- Name: estado_votacion_jurado estado_votacion_jurado_jurado_id_evento_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado_votacion_jurado
    ADD CONSTRAINT estado_votacion_jurado_jurado_id_evento_id_key UNIQUE (jurado_id, evento_id);


--
-- TOC entry 4911 (class 2606 OID 25018)
-- Name: estado_votacion_jurado estado_votacion_jurado_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado_votacion_jurado
    ADD CONSTRAINT estado_votacion_jurado_pkey PRIMARY KEY (id);


--
-- TOC entry 4899 (class 2606 OID 24952)
-- Name: eventos eventos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.eventos
    ADD CONSTRAINT eventos_pkey PRIMARY KEY (id);


--
-- TOC entry 4903 (class 2606 OID 24978)
-- Name: participantes participantes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.participantes
    ADD CONSTRAINT participantes_pkey PRIMARY KEY (id);


--
-- TOC entry 4895 (class 2606 OID 24938)
-- Name: usuarios usuarios_correo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_correo_key UNIQUE (correo);


--
-- TOC entry 4897 (class 2606 OID 24936)
-- Name: usuarios usuarios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_pkey PRIMARY KEY (id);


--
-- TOC entry 4905 (class 2606 OID 24994)
-- Name: votos votos_jurado_id_participante_id_categoria_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.votos
    ADD CONSTRAINT votos_jurado_id_participante_id_categoria_id_key UNIQUE (jurado_id, participante_id, categoria_id);


--
-- TOC entry 4907 (class 2606 OID 24992)
-- Name: votos votos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.votos
    ADD CONSTRAINT votos_pkey PRIMARY KEY (id);


--
-- TOC entry 4912 (class 2606 OID 24963)
-- Name: categorias categorias_evento_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categorias
    ADD CONSTRAINT categorias_evento_id_fkey FOREIGN KEY (evento_id) REFERENCES public.eventos(id) ON DELETE CASCADE;


--
-- TOC entry 4917 (class 2606 OID 25026)
-- Name: estado_votacion_jurado estado_votacion_jurado_evento_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado_votacion_jurado
    ADD CONSTRAINT estado_votacion_jurado_evento_id_fkey FOREIGN KEY (evento_id) REFERENCES public.eventos(id) ON DELETE CASCADE;


--
-- TOC entry 4918 (class 2606 OID 25021)
-- Name: estado_votacion_jurado estado_votacion_jurado_jurado_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado_votacion_jurado
    ADD CONSTRAINT estado_votacion_jurado_jurado_id_fkey FOREIGN KEY (jurado_id) REFERENCES public.usuarios(id) ON DELETE CASCADE;


--
-- TOC entry 4913 (class 2606 OID 24979)
-- Name: participantes participantes_evento_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.participantes
    ADD CONSTRAINT participantes_evento_id_fkey FOREIGN KEY (evento_id) REFERENCES public.eventos(id) ON DELETE CASCADE;


--
-- TOC entry 4914 (class 2606 OID 25005)
-- Name: votos votos_categoria_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.votos
    ADD CONSTRAINT votos_categoria_id_fkey FOREIGN KEY (categoria_id) REFERENCES public.categorias(id) ON DELETE CASCADE;


--
-- TOC entry 4915 (class 2606 OID 24995)
-- Name: votos votos_jurado_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.votos
    ADD CONSTRAINT votos_jurado_id_fkey FOREIGN KEY (jurado_id) REFERENCES public.usuarios(id) ON DELETE CASCADE;


--
-- TOC entry 4916 (class 2606 OID 25000)
-- Name: votos votos_participante_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.votos
    ADD CONSTRAINT votos_participante_id_fkey FOREIGN KEY (participante_id) REFERENCES public.participantes(id) ON DELETE CASCADE;


-- Completed on 2025-11-17 20:51:19

--
-- PostgreSQL database dump complete
--

\unrestrict 2zWRnK0YOwUaw7PQRf3H8MJfVE49HlcRqay8Xhf63xhmdHfMrpCQU1krZ2YTHsa

