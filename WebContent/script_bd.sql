--
-- PostgreSQL database dump
--

\restrict cCg2SKUp7fv5KKPWCcox8HdTwM8FJLzbGVaCHvbMkbVOgdz0HjmP7syQLI7la3p

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-06-01 22:21:39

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
-- TOC entry 228 (class 1259 OID 16464)
-- Name: bitacora; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bitacora (
    id integer NOT NULL,
    usuario_id integer,
    accion character varying(100) NOT NULL,
    detalle text,
    ip character varying(45),
    fecha timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.bitacora OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16463)
-- Name: bitacora_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.bitacora_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.bitacora_id_seq OWNER TO postgres;

--
-- TOC entry 4975 (class 0 OID 0)
-- Dependencies: 227
-- Name: bitacora_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.bitacora_id_seq OWNED BY public.bitacora.id;


--
-- TOC entry 222 (class 1259 OID 16408)
-- Name: categorias; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categorias (
    id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    descripcion text,
    color character varying(20) DEFAULT 'verde'::character varying,
    activa boolean DEFAULT true
);


ALTER TABLE public.categorias OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16407)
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
-- TOC entry 4976 (class 0 OID 0)
-- Dependencies: 221
-- Name: categorias_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categorias_id_seq OWNED BY public.categorias.id;


--
-- TOC entry 224 (class 1259 OID 16421)
-- Name: preguntas_quiz; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.preguntas_quiz (
    id integer NOT NULL,
    categoria_id integer,
    pregunta text NOT NULL,
    opcion_a character varying(300) NOT NULL,
    opcion_b character varying(300) NOT NULL,
    opcion_c character varying(300) NOT NULL,
    opcion_d character varying(300) NOT NULL,
    correcta smallint NOT NULL,
    explicacion text,
    imagen_url character varying(500),
    activa boolean DEFAULT true,
    subcategoria character varying(50) DEFAULT 'general'::character varying,
    CONSTRAINT preguntas_quiz_correcta_check CHECK (((correcta >= 0) AND (correcta <= 3)))
);


ALTER TABLE public.preguntas_quiz OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16420)
-- Name: preguntas_quiz_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.preguntas_quiz_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.preguntas_quiz_id_seq OWNER TO postgres;

--
-- TOC entry 4977 (class 0 OID 0)
-- Dependencies: 223
-- Name: preguntas_quiz_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.preguntas_quiz_id_seq OWNED BY public.preguntas_quiz.id;


--
-- TOC entry 226 (class 1259 OID 16444)
-- Name: puntajes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.puntajes (
    id integer NOT NULL,
    usuario_id integer,
    categoria_id integer,
    puntos integer DEFAULT 0,
    fecha timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.puntajes OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16443)
-- Name: puntajes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.puntajes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.puntajes_id_seq OWNER TO postgres;

--
-- TOC entry 4978 (class 0 OID 0)
-- Dependencies: 225
-- Name: puntajes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.puntajes_id_seq OWNED BY public.puntajes.id;


--
-- TOC entry 220 (class 1259 OID 16388)
-- Name: usuarios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuarios (
    id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    correo character varying(150) NOT NULL,
    clave character varying(64) NOT NULL,
    perfil character varying(20) DEFAULT 'estudiante'::character varying NOT NULL,
    estado character varying(20) DEFAULT 'activo'::character varying NOT NULL,
    fecha_registro timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT usuarios_estado_check CHECK (((estado)::text = ANY ((ARRAY['activo'::character varying, 'bloqueado'::character varying])::text[]))),
    CONSTRAINT usuarios_perfil_check CHECK (((perfil)::text = ANY ((ARRAY['admin'::character varying, 'estudiante'::character varying])::text[])))
);


ALTER TABLE public.usuarios OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16387)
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
-- TOC entry 4979 (class 0 OID 0)
-- Dependencies: 219
-- Name: usuarios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuarios_id_seq OWNED BY public.usuarios.id;


--
-- TOC entry 4788 (class 2604 OID 16467)
-- Name: bitacora id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bitacora ALTER COLUMN id SET DEFAULT nextval('public.bitacora_id_seq'::regclass);


--
-- TOC entry 4779 (class 2604 OID 16411)
-- Name: categorias id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categorias ALTER COLUMN id SET DEFAULT nextval('public.categorias_id_seq'::regclass);


--
-- TOC entry 4782 (class 2604 OID 16424)
-- Name: preguntas_quiz id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.preguntas_quiz ALTER COLUMN id SET DEFAULT nextval('public.preguntas_quiz_id_seq'::regclass);


--
-- TOC entry 4785 (class 2604 OID 16447)
-- Name: puntajes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.puntajes ALTER COLUMN id SET DEFAULT nextval('public.puntajes_id_seq'::regclass);


--
-- TOC entry 4775 (class 2604 OID 16391)
-- Name: usuarios id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios ALTER COLUMN id SET DEFAULT nextval('public.usuarios_id_seq'::regclass);


--
-- TOC entry 4969 (class 0 OID 16464)
-- Dependencies: 228
-- Data for Name: bitacora; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bitacora (id, usuario_id, accion, detalle, ip, fecha) FROM stdin;
1	1	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-05-31 09:23:00.482356
2	2	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-05-31 09:23:57.074721
3	1	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-05-31 09:26:01.804931
4	2	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-05-31 09:29:09.196997
5	1	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-05-31 12:22:16.287813
6	2	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 16:55:17.710142
7	2	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 17:45:41.356549
8	2	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 18:13:29.321313
9	1	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 19:14:07.309919
10	1	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 19:22:02.567686
11	3	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 19:27:04.700343
12	1	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 19:27:21.598314
13	1	bloquear_usuario	ID:3	0:0:0:0:0:0:0:1	2026-06-01 19:27:29.017119
14	1	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 19:43:20.178729
15	2	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 19:43:47.488599
16	2	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 19:51:05.349714
17	2	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 20:10:45.614728
18	2	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 20:20:05.868278
19	2	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 20:23:50.893695
20	2	quiz_completado	Sub:cat1 Pts:0	0:0:0:0:0:0:0:1	2026-06-01 20:24:33.297757
21	2	quiz_completado	Sub:cat1 Pts:0	0:0:0:0:0:0:0:1	2026-06-01 20:31:31.877172
22	2	quiz_completado	Sub:cat1 Pts:0	0:0:0:0:0:0:0:1	2026-06-01 20:37:32.494421
23	2	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 20:43:22.996439
24	2	quiz	Sub:cabeza Pts:100	0:0:0:0:0:0:0:1	2026-06-01 20:44:05.819751
25	2	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 20:51:23.619069
26	1	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 20:53:52.91859
29	2	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 21:00:02.262941
30	1	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 21:08:21.35065
31	1	eliminar_usuario	ID:4	0:0:0:0:0:0:0:1	2026-06-01 21:08:56.689422
32	1	login	Ingresó al sistema	0:0:0:0:0:0:0:1	2026-06-01 21:13:48.505445
33	1	eliminar_usuario	ID:4	0:0:0:0:0:0:0:1	2026-06-01 21:13:58.195713
\.


--
-- TOC entry 4963 (class 0 OID 16408)
-- Dependencies: 222
-- Data for Name: categorias; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categorias (id, nombre, descripcion, color, activa) FROM stdin;
1	Partes Externas	Cabeza, torso, extremidades y esqueleto	verde	t
2	Sistemas del Cuerpo	Circulatorio, respiratorio y digestivo	rojo	t
3	Los 5 Sentidos	Vista, oido, gusto, olfato y tacto	morado	t
\.


--
-- TOC entry 4965 (class 0 OID 16421)
-- Dependencies: 224
-- Data for Name: preguntas_quiz; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.preguntas_quiz (id, categoria_id, pregunta, opcion_a, opcion_b, opcion_c, opcion_d, correcta, explicacion, imagen_url, activa, subcategoria) FROM stdin;
1	1	¿Cuántos ojos tiene una persona?	Uno	Dos	Tres	Cuatro	1	¡Tenemos DOS ojos! Nos ayudan a ver todo lo que está a nuestro alrededor.	\N	t	cabeza
2	1	¿Para qué sirve la nariz?	Para escuchar	Para ver	Para oler y respirar	Para comer	2	¡La nariz nos ayuda a OLER las cosas y también a RESPIRAR el aire!	\N	t	cabeza
3	1	¿Dónde está el cerebro?	En el pecho	En el estómago	En la cabeza	En el brazo	2	¡El cerebro está dentro de nuestra CABEZA, protegido por el cráneo!	\N	t	cabeza
4	1	¿Para qué sirven los oídos?	Para ver	Para escuchar los sonidos	Para comer	Para respirar	1	¡Los oídos nos ayudan a ESCUCHAR música, voces y todos los sonidos!	\N	t	cabeza
5	1	¿Cuántas orejas tenemos?	Una	Dos	Tres	Ninguna	1	¡Tenemos DOS orejas, una a cada lado de la cabeza!	\N	t	cabeza
6	1	¿Para qué sirve la boca?	Solo para hablar	Para ver	Para comer y hablar	Para oler	2	¡La boca nos sirve para COMER los alimentos y también para HABLAR!	\N	t	cabeza
7	1	¿Qué hueso protege al cerebro?	La costilla	El cráneo	La rodilla	El codo	1	¡El CRÁNEO es el hueso duro que protege nuestro cerebro como un casco!	\N	t	cabeza
8	1	¿Cuántos dientes de leche tienen los niños?	10	20	30	40	1	¡Los niños tienen 20 dientes de leche! Luego salen los dientes permanentes.	\N	t	cabeza
9	1	¿Qué parte de la cara usamos para ver?	La nariz	La boca	Los ojos	Las orejas	2	¡Usamos los OJOS para ver todo lo que nos rodea!	\N	t	cabeza
10	1	¿Para qué sirve la lengua?	Para ver	Para sentir los sabores	Para escuchar	Para oler	1	¡La lengua nos ayuda a sentir los SABORES: dulce, salado, amargo y ácido!	\N	t	cabeza
11	1	¿Cuántos brazos tenemos?	Uno	Dos	Tres	Cuatro	1	¡Tenemos DOS brazos! Uno derecho y uno izquierdo.	\N	t	extremidades
12	1	¿Cuántos dedos hay en una mano?	Tres	Cuatro	Cinco	Seis	2	¡Cada mano tiene CINCO dedos: pulgar, índice, medio, anular y meñique!	\N	t	extremidades
13	1	¿Para qué usamos las piernas?	Para comer	Para ver	Para caminar y correr	Para escuchar	2	¡Las piernas nos permiten CAMINAR, CORRER, saltar y movernos!	\N	t	extremidades
14	1	¿Cómo se llama la parte que dobla el brazo?	La rodilla	El codo	El tobillo	La muñeca	1	¡El CODO es la articulación que nos permite doblar el brazo!	\N	t	extremidades
15	1	¿Cuántos dedos hay en los dos pies juntos?	5	8	10	12	2	¡Cada pie tiene 5 dedos, así que los DOS pies juntos tienen 10 dedos!	\N	t	extremidades
16	1	¿Cómo se llama la parte que dobla la pierna?	El codo	La muñeca	La rodilla	El tobillo	2	¡La RODILLA es la articulación que nos permite doblar la pierna!	\N	t	extremidades
17	1	¿Para qué usamos las manos?	Para escuchar	Para ver	Para agarrar y tocar las cosas	Para respirar	2	¡Las manos nos permiten AGARRAR objetos, escribir, dibujar y tocar!	\N	t	extremidades
18	1	¿Qué protege a los huesos de las piernas y brazos?	La piel y los músculos	Solo la piel	Nada los protege	Los dientes	0	¡La PIEL y los MÚSCULOS protegen a los huesos de nuestras extremidades!	\N	t	extremidades
19	1	¿Cuántas piernas tenemos?	Una	Dos	Tres	Cuatro	1	¡Tenemos DOS piernas que nos ayudan a mantenernos de pie y movernos!	\N	t	extremidades
20	1	¿Qué parte conecta la mano con el brazo?	El codo	La rodilla	La muñeca	El tobillo	2	¡La MUÑECA conecta la mano con el brazo y nos permite girar la mano!	\N	t	extremidades
21	1	¿Qué protegen las costillas?	El cerebro	El corazón y los pulmones	Las piernas	Los ojos	1	¡Las COSTILLAS forman una jaula que protege el corazón y los pulmones!	\N	t	torso
22	1	¿Cuántos pares de costillas tiene el cuerpo?	6 pares	12 pares	20 pares	4 pares	1	¡Tenemos 12 pares de costillas, que son 24 costillas en total!	\N	t	torso
23	1	¿Dónde está el estómago?	En la cabeza	En el brazo	En el abdomen (barriga)	En la pierna	2	¡El estómago está en el ABDOMEN, que es la parte de la barriga!	\N	t	torso
24	1	¿Qué hueso está en el centro del pecho?	El fémur	El cráneo	El esternón	La costilla	2	¡El ESTERNÓN es el hueso plano en el centro del pecho al que se unen las costillas!	\N	t	torso
25	1	¿Dónde está el corazón en el cuerpo?	En el abdomen	En la cabeza	En el pecho, lado izquierdo	En el brazo	2	¡El corazón está en el PECHO, un poco hacia el lado izquierdo!	\N	t	torso
26	1	¿Para qué sirve el ombligo?	Para respirar	Fue donde te unías a tu mamá antes de nacer	Para ver	Para comer	1	¡El ombligo es la marca donde estabas unido a tu mamá cuando estabas en su barriga!	\N	t	torso
27	1	¿Qué órganos hay en el pecho?	El cerebro y los ojos	El corazón y los pulmones	El estómago y los riñones	Los huesos de la pierna	1	¡En el PECHO están el CORAZÓN y los PULMONES, protegidos por las costillas!	\N	t	torso
28	1	¿Qué hace el diafragma?	Nos ayuda a ver	Nos ayuda a respirar	Nos ayuda a caminar	Nos ayuda a pensar	1	¡El DIAFRAGMA es un músculo que sube y baja para ayudarnos a RESPIRAR!	\N	t	torso
29	1	¿Cómo se llama la columna que sostiene nuestro cuerpo?	El esternón	La costilla	La columna vertebral	El fémur	2	¡La COLUMNA VERTEBRAL es la serie de huesos que sostiene todo nuestro cuerpo!	\N	t	torso
30	1	¿Dónde está el hígado?	En la cabeza	En el lado derecho del abdomen	En el pecho	En el brazo	1	¡El HÍGADO está en el lado derecho del abdomen y limpia la sangre!	\N	t	torso
31	1	¿Cuántos huesos tiene el cuerpo de un adulto?	100 huesos	150 huesos	206 huesos	300 huesos	2	¡El cuerpo adulto tiene 206 HUESOS! Los bebés nacen con más de 300.	\N	t	esqueleto
32	1	¿Para qué sirven los huesos?	Solo para crecer	Para dar forma y proteger el cuerpo	Para respirar	Para ver	1	¡Los HUESOS dan forma a nuestro cuerpo y protegen los órganos importantes!	\N	t	esqueleto
33	1	¿Cuál es el hueso más largo del cuerpo?	El húmero (brazo)	El cráneo	El fémur (muslo)	La costilla	2	¡El FÉMUR, el hueso del muslo de la pierna, es el más largo del cuerpo!	\N	t	esqueleto
34	1	¿Qué hay dentro de los huesos grandes?	Sangre	Médula ósea que produce glóbulos	Agua	Músculos	1	¡Dentro de los huesos hay MÉDULA ÓSEA que fabrica los glóbulos de la sangre!	\N	t	esqueleto
35	1	¿Cómo se llaman los puntos donde se unen dos huesos?	Músculos	Venas	Articulaciones	Nervios	2	¡Las ARTICULACIONES son donde se unen los huesos, como el codo y la rodilla!	\N	t	esqueleto
36	1	¿De qué están hechos los huesos?	De madera	De calcio y fósforo	De plástico	De metal	1	¡Los huesos están hechos principalmente de CALCIO y fósforo, por eso la leche los fortalece!	\N	t	esqueleto
37	1	¿Qué le pasa al esqueleto cuando somos bebés?	Tenemos más huesos que de adultos	Tenemos menos huesos	Tenemos los mismos	No tenemos huesos	0	¡Los bebés nacen con más de 300 huesos! Algunos se fusionan al crecer hasta quedar 206.	\N	t	esqueleto
38	1	¿Cuál es el hueso más pequeño del cuerpo?	El fémur	El cráneo	El estribo (en el oído)	La costilla	2	¡El ESTRIBO, dentro del oído, es el hueso más pequeño, ¡mide solo 3mm!	\N	t	esqueleto
39	1	¿Qué necesitan los huesos para crecer fuertes?	Mucho azúcar	Calcio y vitamina D	Solo agua	Sal	1	¡Los huesos necesitan CALCIO (leche, queso) y VITAMINA D (sol) para crecer fuertes!	\N	t	esqueleto
40	1	¿Qué son los tendones?	Huesos pequeños	Lo que une los músculos a los huesos	Venas del corazón	Nervios del cerebro	1	¡Los TENDONES son como cuerdas que unen los músculos a los huesos para que podamos movernos!	\N	t	esqueleto
41	2	¿Qué bombea la sangre por todo el cuerpo?	Los pulmones	El estómago	El corazón	El cerebro	2	¡El CORAZÓN bombea la sangre por todo el cuerpo como una bomba!	\N	t	circulatorio
42	2	¿De qué color es la sangre?	Azul	Verde	Roja	Amarilla	2	¡La sangre es ROJA porque tiene glóbulos rojos que llevan el oxígeno!	\N	t	circulatorio
43	2	¿Cuántas veces late el corazón en un minuto cuando descansamos?	10 veces	30 veces	60 a 100 veces	200 veces	2	¡El corazón late entre 60 y 100 veces por minuto cuando estamos descansando!	\N	t	circulatorio
44	2	¿Cómo se llaman los tubos que llevan sangre del corazón al cuerpo?	Nervios	Arterias	Tendones	Bronquios	1	¡Las ARTERIAS son los tubos que llevan la sangre desde el corazón a todo el cuerpo!	\N	t	circulatorio
45	2	¿Cómo se llaman los tubos que regresan la sangre al corazón?	Arterias	Músculos	Venas	Huesos	2	¡Las VENAS son los tubos que regresan la sangre desde el cuerpo de vuelta al corazón!	\N	t	circulatorio
46	2	¿Qué llevan los glóbulos rojos a todo el cuerpo?	Agua	Oxígeno	Comida	Calcio	1	¡Los GLÓBULOS ROJOS llevan OXÍGENO a todas las células del cuerpo!	\N	t	circulatorio
47	2	¿Cuántas veces al día late el corazón aproximadamente?	1,000 veces	10,000 veces	100,000 veces	1,000,000 veces	2	¡El corazón late unas 100,000 veces al día sin descansar nunca!	\N	t	circulatorio
48	2	¿Qué tamaño tiene el corazón?	Como una sandía	Como tu puño cerrado	Como una uva	Como una pelota de fútbol	1	¡El corazón tiene el tamaño de tu PUÑO cerrado!	\N	t	circulatorio
49	2	¿Qué defiende al cuerpo de las enfermedades en la sangre?	Los glóbulos rojos	Los glóbulos blancos	Las plaquetas	Las arterias	1	¡Los GLÓBULOS BLANCOS son los soldados de la sangre que luchan contra las enfermedades!	\N	t	circulatorio
50	2	¿Qué hace la sangre cuando te cortas para parar el sangrado?	Nada	Las plaquetas forman un coágulo	Se evapora	Se vuelve azul	1	¡Las PLAQUETAS forman un coágulo (como una tapita) para parar el sangrado cuando te cortas!	\N	t	circulatorio
51	2	¿Qué órganos usamos para respirar?	El corazón	Los riñones	Los pulmones	El estómago	2	¡Los PULMONES son los órganos que usamos para respirar el aire!	\N	t	respiratorio
52	2	¿Cuántos pulmones tenemos?	Uno	Dos	Tres	Cuatro	1	¡Tenemos DOS pulmones: el pulmón derecho y el pulmón izquierdo!	\N	t	respiratorio
53	2	¿Qué gas tomamos del aire cuando respiramos?	Dióxido de carbono	Hidrógeno	Oxígeno	Nitrógeno	2	¡Tomamos OXÍGENO del aire, que es lo que el cuerpo necesita para vivir!	\N	t	respiratorio
54	2	¿Qué gas expulsamos cuando respiramos?	Oxígeno	Dióxido de carbono	Hidrógeno	Vapor de agua solo	1	¡Expulsamos DIÓXIDO DE CARBONO, que es el gas de desecho que produce nuestro cuerpo!	\N	t	respiratorio
55	2	¿Cuántas veces respiramos en un minuto?	2 veces	5 veces	15 a 20 veces	100 veces	2	¡Respiramos entre 15 y 20 veces por minuto sin darnos cuenta!	\N	t	respiratorio
56	2	¿Por dónde entra el aire al cuerpo?	Por los ojos	Por la nariz y la boca	Por los oídos	Por la piel	1	¡El aire entra por la NARIZ y la BOCA, luego baja por la garganta a los pulmones!	\N	t	respiratorio
57	2	¿Cómo se llama el tubo que lleva el aire desde la garganta a los pulmones?	El esófago	La tráquea	La vena	El intestino	1	¡La TRÁQUEA es el tubo que lleva el aire desde la garganta hasta los pulmones!	\N	t	respiratorio
58	2	¿Qué es el diafragma?	Un hueso del pecho	Un músculo que nos ayuda a respirar	Un pulmón pequeño	Una vena grande	1	¡El DIAFRAGMA es un músculo debajo de los pulmones que sube y baja para respirar!	\N	t	respiratorio
59	2	¿Por qué vemos vapor cuando respiramos en el frío?	Porque los pulmones están calientes	Porque el aire caliente que sale se enfría y forma vapor	Porque estamos enfermos	Porque la nariz produce vapor	1	¡El aire CALIENTE que expulsamos se enfría con el frío del ambiente y forma pequeñas gotitas de vapor!	\N	t	respiratorio
60	2	¿Qué pasa con los pulmones cuando hacemos ejercicio?	Dejan de funcionar	Respiramos más rápido para dar más oxígeno	Respiramos más lento	No cambia nada	1	¡Al hacer ejercicio necesitamos más oxígeno, así que respiramos MÁS RÁPIDO para dárselo al cuerpo!	\N	t	respiratorio
61	2	¿Dónde empieza la digestión de la comida?	En el estómago	En la boca	En el intestino	En el hígado	1	¡La digestión empieza en la BOCA cuando masticamos y la saliva mezcla la comida!	\N	t	digestivo
62	2	¿Para qué sirve el estómago?	Para respirar	Para pensar	Para deshacer y mezclar la comida	Para bombear sangre	2	¡El ESTÓMAGO deshace y mezcla la comida con jugos especiales para digerirla!	\N	t	digestivo
63	2	¿Cómo se llama el tubo que lleva la comida de la boca al estómago?	La tráquea	El esófago	El intestino	La vena	1	¡El ESÓFAGO es el tubo que lleva la comida desde la boca hasta el estómago!	\N	t	digestivo
64	2	¿Dónde se absorben los nutrientes de la comida?	En el estómago	En la boca	En el intestino delgado	En el corazón	2	¡El INTESTINO DELGADO absorbe los nutrientes de la comida para que el cuerpo los use!	\N	t	digestivo
65	2	¿Por qué hacemos ruido en la barriga cuando tenemos hambre?	Porque el estómago se rompe	Porque el estómago se mueve buscando comida	Porque los pulmones hacen ruido	Porque el corazón late fuerte	1	¡El estómago se MUEVE y hace ruidos cuando está vacío y busca comida!	\N	t	digestivo
66	2	¿Cuánto mide el intestino delgado aproximadamente?	20 centímetros	1 metro	6 a 7 metros	20 metros	2	¡El intestino delgado mide entre 6 y 7 METROS, está enrollado dentro de la barriga!	\N	t	digestivo
67	2	¿Para qué sirve el hígado?	Para respirar	Para limpiar la sangre y ayudar a digerir	Para bombear sangre	Para ver	1	¡El HÍGADO limpia la sangre y produce bilis que ayuda a digerir las grasas!	\N	t	digestivo
68	2	¿Qué pasa con lo que el cuerpo no necesita de la comida?	Se queda en el estómago	Se va al intestino grueso y sale del cuerpo	Va al corazón	Sube al cerebro	1	¡Lo que el cuerpo no necesita va al INTESTINO GRUESO y después sale del cuerpo!	\N	t	digestivo
69	2	¿Cuánto tiempo tarda en digerirse la comida aproximadamente?	10 minutos	1 hora	6 a 8 horas	3 días	2	¡La digestión completa tarda entre 6 y 8 HORAS desde que comemos hasta que el cuerpo termina!	\N	t	digestivo
70	2	¿Por qué es importante masticar bien la comida?	Para hacer ruido	Para que sea más fácil digerirla	Solo para saborearla	Para enfriarla	1	¡Masticar bien hace trozos más pequeños que son MÁS FÁCILES de digerir para el estómago!	\N	t	digestivo
71	3	¿Con qué vemos las cosas?	Con la nariz	Con los ojos	Con las orejas	Con la boca	1	¡Usamos los OJOS para ver todo lo que nos rodea!	\N	t	vista
72	3	¿Qué parte del ojo da color a los ojos?	La pupila	El iris	La córnea	La retina	1	¡El IRIS es la parte de color del ojo — puede ser café, verde, azul o gris!	\N	t	vista
73	3	¿Para qué sirven las pestañas?	Para ver mejor	Para proteger los ojos del polvo	Para escuchar	Para oler	1	¡Las PESTAÑAS protegen los ojos del polvo, el sudor y las cosas que puedan entrar!	\N	t	vista
74	3	¿Por qué parpadeamos?	Porque tenemos sueño siempre	Para limpiar y humectar los ojos	Para ver mejor	Para respirar	1	¡Parpadeamos para LIMPIAR y HUMECTAR los ojos, como un limpiaparabrisas!	\N	t	vista
75	3	¿Qué es la pupila del ojo?	La parte de color	El punto negro del centro que deja entrar la luz	La parte blanca	Las pestañas	1	¡La PUPILA es el punto negro en el centro del ojo que deja entrar la luz para que veamos!	\N	t	vista
76	3	¿Qué debemos hacer para cuidar nuestros ojos?	Mirar el sol directamente	No dormir	No frotarlos con las manos sucias	Pasar muchas horas en pantallas	2	¡Debemos cuidar los ojos NO FROTÁNDOLOS con manos sucias y descansando de las pantallas!	\N	t	vista
77	3	¿Por qué lloramos lágrimas?	Porque los ojos producen agua para limpiarse y expresar emociones	Porque tenemos agua en el cerebro	Porque los ojos están rotos	Porque respiramos mal	0	¡Las LÁGRIMAS limpian los ojos y también salen cuando sentimos emociones fuertes!	\N	t	vista
78	3	¿Qué animal tiene los ojos más grandes en proporción a su cuerpo?	El elefante	El tarsero	El perro	El gato	1	¡El TARSERO, un pequeño primate, tiene los ojos más grandes en proporción a su cuerpo!	\N	t	vista
79	3	¿Qué pasa cuando entramos a un cuarto oscuro?	Los ojos dejan de funcionar	La pupila se agranda para dejar entrar más luz	La pupila se hace más pequeña	Los ojos se cierran solos	1	¡En la oscuridad la PUPILA se AGRANDA para dejar entrar más luz y poder ver algo!	\N	t	vista
80	3	¿Cuántos colores puede ver el ojo humano aproximadamente?	100 colores	1,000 colores	10 millones de colores	100 colores solo	2	¡El ojo humano puede distinguir hasta 10 MILLONES de colores diferentes!	\N	t	vista
81	3	¿Con qué escuchamos los sonidos?	Con los ojos	Con la nariz	Con los oídos	Con la boca	2	¡Usamos los OÍDOS para escuchar todos los sonidos a nuestro alrededor!	\N	t	oido
82	3	¿Cuántos oídos tenemos?	Uno	Dos	Tres	Cuatro	1	¡Tenemos DOS oídos, uno en cada lado de la cabeza!	\N	t	oido
83	3	¿Cómo llegan los sonidos a nuestro oído?	Por la luz	Por ondas de sonido en el aire	Por el agua	Por el suelo solo	1	¡Los sonidos viajan como ONDAS por el aire y entran por nuestra oreja al oído!	\N	t	oido
84	3	¿Cuál es el hueso más pequeño del cuerpo y está en el oído?	El fémur	El cráneo	El estribo	La costilla	2	¡El ESTRIBO es el hueso más pequeño del cuerpo y está dentro del oído, mide solo 3mm!	\N	t	oido
85	3	¿Para qué también nos ayudan los oídos además de escuchar?	Para ver	Para mantener el equilibrio	Para respirar	Para comer	1	¡Los oídos también nos ayudan a mantener el EQUILIBRIO y no caernos!	\N	t	oido
86	3	¿Por qué no debemos meter objetos en el oído?	Porque hace calor	Porque podemos lastimar el tímpano y quedarnos sordos	Porque se ensucia	Porque duele siempre	1	¡Meter objetos en el oído puede lastimar el TÍMPANO y causar problemas para escuchar!	\N	t	oido
87	3	¿Qué es el tímpano?	Un hueso grande	Una membrana que vibra con el sonido	Un músculo	Una vena	1	¡El TÍMPANO es una membrana delgada que vibra cuando llegan los sonidos, como un tambor!	\N	t	oido
88	3	¿Por qué a veces nos duelen los oídos en el avión?	Porque el avión hace ruido	Por el cambio de presión del aire	Porque hace frío	Porque el asiento es duro	1	¡En el avión la PRESIÓN del aire cambia y eso puede causar molestias en los oídos!	\N	t	oido
89	3	¿Qué animal tiene el oído más desarrollado?	El perro	El murciélago	El gato	El delfín	1	¡El MURCIÉLAGO tiene oídos increíbles — usa el sonido para orientarse en la oscuridad!	\N	t	oido
90	3	¿Por qué debemos bajar el volumen de los audífonos?	Para ahorrar batería	El volumen alto puede dañar el oído para siempre	Para que otros no escuchen	Porque suena mejor bajo	1	¡El volumen muy ALTO daña las células del oído y puede causar sordera permanente!	\N	t	oido
91	3	¿Con qué sentimos los sabores de la comida?	Con la nariz	Con los ojos	Con la lengua	Con los oídos	2	¡Usamos la LENGUA para sentir los sabores de todo lo que comemos!	\N	t	gusto
92	3	¿Cuántos sabores básicos puede detectar la lengua?	2 sabores	3 sabores	5 sabores	10 sabores	2	¡La lengua detecta 5 sabores básicos: dulce, salado, amargo, ácido y umami!	\N	t	gusto
93	3	¿Cómo se llaman las pequeñas bolitas de la lengua que detectan los sabores?	Dientes	Papilas gustativas	Nervios	Músculos	1	¡Las PAPILAS GUSTATIVAS son los pequeños receptores de la lengua que detectan los sabores!	\N	t	gusto
94	3	¿Qué sabor tiene el azúcar?	Amargo	Salado	Dulce	Ácido	2	¡El azúcar tiene sabor DULCE, que es uno de los 5 sabores que detecta la lengua!	\N	t	gusto
95	3	¿Qué sabor tiene el limón?	Dulce	Salado	Amargo	Ácido	3	¡El limón tiene sabor ÁCIDO, que hace que fruncemos la cara cuando lo probamos!	\N	t	gusto
96	3	¿Por qué la comida no sabe igual cuando estamos resfriados?	Porque la lengua se enferma	Porque el olfato ayuda al gusto y cuando estamos tapados no olemos bien	Porque el estómago duele	Porque tomamos medicina	1	¡El OLFATO y el GUSTO trabajan juntos — cuando estamos tapados no olemos y la comida sabe diferente!	\N	t	gusto
97	3	¿Cuántas papilas gustativas tiene la lengua aproximadamente?	100	1,000	10,000	1,000,000	2	¡La lengua tiene unas 10,000 PAPILAS GUSTATIVAS que nos ayudan a detectar sabores!	\N	t	gusto
98	3	¿Qué sabor tiene la sal?	Dulce	Salado	Amargo	Ácido	1	¡La sal tiene sabor SALADO, que es otro de los 5 sabores básicos!	\N	t	gusto
99	3	¿Qué parte de la lengua detecta mejor el sabor dulce?	La punta de la lengua	Los lados	La parte de atrás	Todo por igual	0	¡La PUNTA de la lengua es más sensible al sabor dulce!	\N	t	gusto
100	3	¿Por qué a los bebés les gustan más los sabores dulces?	Porque comen mucho dulce	Porque nacemos prefiriendo el dulce que es energía fácil	Porque los amargos los enferman	Porque no tienen papilas	1	¡Nacemos prefiriendo el DULCE porque es una señal de que hay energía, y rechazamos el amargo que puede ser veneno!	\N	t	gusto
101	3	¿Con qué olemos?	Con los ojos	Con la nariz	Con la boca	Con los oídos	1	¡Usamos la NARIZ para oler todas las cosas a nuestro alrededor!	\N	t	olfato
102	3	¿Cuántos olores diferentes puede reconocer la nariz?	100 olores	1,000 olores	1 millón de olores	Solo 10 olores	2	¡La nariz puede reconocer más de UN MILLÓN de olores diferentes!	\N	t	olfato
103	3	¿Para qué nos sirve el sentido del olfato?	Solo para oler flores	Para detectar peligros como el humo o comida dañada	Solo para oler comida	No sirve para nada importante	1	¡El olfato nos ayuda a detectar PELIGROS como humo, gas o comida en mal estado!	\N	t	olfato
104	3	¿Dónde están los receptores del olfato?	En la lengua	En la parte alta de la nariz	En los ojos	En los oídos	1	¡Los receptores del olfato están en la parte ALTA de la nariz, cerca del cerebro!	\N	t	olfato
105	3	¿Por qué cuando tenemos gripa no olemos bien?	Porque la nariz se cierra con la mucosidad	Porque el cerebro deja de funcionar	Porque los oídos tapan la nariz	Porque comemos mal	0	¡Cuando estamos congestionados la MUCOSIDAD tapa los receptores y no podemos oler bien!	\N	t	olfato
106	3	¿Qué sentido está más relacionado con los recuerdos y emociones?	La vista	El tacto	El olfato	El oído	2	¡El OLFATO está muy conectado con la memoria — un olor puede recordarnos momentos del pasado!	\N	t	olfato
107	3	¿Qué animal tiene el olfato más desarrollado?	El gato	El perro	El pez	El pájaro	1	¡El PERRO tiene un olfato hasta 100,000 veces más potente que el humano!	\N	t	olfato
108	3	¿Para qué sirve el olfato cuando comemos?	Para nada	Ayuda a saborear mejor la comida junto con el gusto	Solo para oler si está caliente	Para masticar	1	¡El olfato y el gusto trabajan JUNTOS — el aroma de la comida potencia el sabor que sentimos!	\N	t	olfato
109	3	¿Cuántos tipos de receptores del olfato tenemos?	5 tipos	50 tipos	400 tipos	10 tipos	2	¡Tenemos unos 400 tipos de RECEPTORES olfativos que combinados detectan millones de olores!	\N	t	olfato
110	3	¿Por qué algunas personas no pueden oler?	Porque no tienen nariz	Por una condición llamada anosmia	Porque no practican	Porque duermen mucho	1	¡La ANOSMIA es cuando una persona no puede oler, puede ser desde nacimiento o por enfermedad!	\N	t	olfato
111	3	¿Con qué sentimos el tacto?	Con los ojos	Con la nariz	Con la piel	Con los oídos	2	¡Sentimos el tacto con la PIEL, que cubre todo nuestro cuerpo!	\N	t	tacto
112	3	¿Qué cosas puede sentir la piel?	Solo el calor	Calor, frío, presión y dolor	Solo el frío	Solo el dolor	1	¡La piel puede sentir CALOR, FRÍO, PRESIÓN, TEXTURA y DOLOR!	\N	t	tacto
113	3	¿Cuál es el órgano más grande del cuerpo?	El corazón	El cerebro	La piel	El hígado	2	¡La PIEL es el órgano más grande del cuerpo — cubre toda su superficie!	\N	t	tacto
114	3	¿Qué parte del cuerpo tiene más receptores del tacto?	La espalda	Las puntas de los dedos	Los pies	Las rodillas	1	¡Las PUNTAS DE LOS DEDOS tienen muchísimos receptores del tacto, por eso somos tan sensibles ahí!	\N	t	tacto
115	3	¿Para qué sirve sentir dolor?	Para nada, es malo siempre	Para avisarnos que algo nos está dañando	Para dormir mejor	Para crecer más rápido	1	¡El DOLOR es una señal importante que nos avisa que algo nos está haciendo daño para que nos protejamos!	\N	t	tacto
116	3	¿Por qué cuando tocamos hielo sentimos frío?	Porque el hielo tiene frío adentro	Los receptores de la piel detectan la temperatura baja y avisan al cerebro	Porque la piel se congela	Porque el agua es fría	1	¡Los RECEPTORES de temperatura en la piel detectan el frío y mandan una señal al cerebro!	\N	t	tacto
117	3	¿Cuántas capas tiene la piel?	Una capa	Dos capas principales	Tres capas principales	Diez capas	2	¡La piel tiene TRES capas: la epidermis (exterior), la dermis y la hipodermis (interior)!	\N	t	tacto
118	3	¿Por qué nos da cosquillas?	Porque la piel está sucia	Los receptores del tacto se activan rápido en zonas sensibles	Porque tenemos miedo	Porque estamos enfermos	1	¡Las cosquillas ocurren porque los RECEPTORES del tacto se activan muy rápido en zonas muy sensibles!	\N	t	tacto
119	3	¿Qué hace la piel cuando hace mucho calor?	Se cae	Produce sudor para enfriarnos	Se vuelve más gruesa	Deja de funcionar	1	¡Cuando hace calor la piel produce SUDOR que al evaporarse enfría nuestro cuerpo!	\N	t	tacto
120	3	¿Para qué sirven las huellas digitales de los dedos?	Solo para identificarnos	Para agarrar mejor los objetos y también identificarnos	Solo para decoración	Para sentir temperatura	1	¡Las HUELLAS DIGITALES nos ayudan a AGARRAR mejor los objetos y también son únicas en cada persona!	\N	t	tacto
\.


--
-- TOC entry 4967 (class 0 OID 16444)
-- Dependencies: 226
-- Data for Name: puntajes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.puntajes (id, usuario_id, categoria_id, puntos, fecha) FROM stdin;
4	2	1	100	2026-06-01 20:44:05.556025
\.


--
-- TOC entry 4961 (class 0 OID 16388)
-- Dependencies: 220
-- Data for Name: usuarios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuarios (id, nombre, correo, clave, perfil, estado, fecha_registro) FROM stdin;
1	Administrador	admin@kids.edu	aa7e25a89b1c97bb11dff5df219aa1ac0e1a0d31628436f327b887312d885065	admin	activo	2026-05-31 08:43:09.569405
2	DANIEL LARA	laralemadanielalexander@gmail.com	477707f6d7a52d30cf5752d15c0d59536e0c8125ab90d047516c7329a782b108	estudiante	activo	2026-05-31 09:23:44.558172
3	Alexander Lema	alexander@gmail.com	56d32c4144345d808b85a4428a9ce53d59365356d92f81f89f4ded57f16549ef	estudiante	bloqueado	2026-06-01 19:25:21.943072
\.


--
-- TOC entry 4980 (class 0 OID 0)
-- Dependencies: 227
-- Name: bitacora_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.bitacora_id_seq', 33, true);


--
-- TOC entry 4981 (class 0 OID 0)
-- Dependencies: 221
-- Name: categorias_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categorias_id_seq', 3, true);


--
-- TOC entry 4982 (class 0 OID 0)
-- Dependencies: 223
-- Name: preguntas_quiz_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.preguntas_quiz_id_seq', 120, true);


--
-- TOC entry 4983 (class 0 OID 0)
-- Dependencies: 225
-- Name: puntajes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.puntajes_id_seq', 5, true);


--
-- TOC entry 4984 (class 0 OID 0)
-- Dependencies: 219
-- Name: usuarios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuarios_id_seq', 4, true);


--
-- TOC entry 4807 (class 2606 OID 16474)
-- Name: bitacora bitacora_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bitacora
    ADD CONSTRAINT bitacora_pkey PRIMARY KEY (id);


--
-- TOC entry 4799 (class 2606 OID 16419)
-- Name: categorias categorias_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categorias
    ADD CONSTRAINT categorias_pkey PRIMARY KEY (id);


--
-- TOC entry 4802 (class 2606 OID 16437)
-- Name: preguntas_quiz preguntas_quiz_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.preguntas_quiz
    ADD CONSTRAINT preguntas_quiz_pkey PRIMARY KEY (id);


--
-- TOC entry 4805 (class 2606 OID 16452)
-- Name: puntajes puntajes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.puntajes
    ADD CONSTRAINT puntajes_pkey PRIMARY KEY (id);


--
-- TOC entry 4795 (class 2606 OID 16406)
-- Name: usuarios usuarios_correo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_correo_key UNIQUE (correo);


--
-- TOC entry 4797 (class 2606 OID 16404)
-- Name: usuarios usuarios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_pkey PRIMARY KEY (id);


--
-- TOC entry 4808 (class 1259 OID 16481)
-- Name: idx_bitacora_usuario; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_bitacora_usuario ON public.bitacora USING btree (usuario_id);


--
-- TOC entry 4803 (class 1259 OID 16482)
-- Name: idx_puntajes_usuario; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_puntajes_usuario ON public.puntajes USING btree (usuario_id);


--
-- TOC entry 4800 (class 1259 OID 16483)
-- Name: idx_quiz_categoria; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_quiz_categoria ON public.preguntas_quiz USING btree (categoria_id);


--
-- TOC entry 4793 (class 1259 OID 16480)
-- Name: idx_usuarios_correo; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_usuarios_correo ON public.usuarios USING btree (correo);


--
-- TOC entry 4812 (class 2606 OID 16475)
-- Name: bitacora bitacora_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bitacora
    ADD CONSTRAINT bitacora_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id);


--
-- TOC entry 4809 (class 2606 OID 16438)
-- Name: preguntas_quiz preguntas_quiz_categoria_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.preguntas_quiz
    ADD CONSTRAINT preguntas_quiz_categoria_id_fkey FOREIGN KEY (categoria_id) REFERENCES public.categorias(id);


--
-- TOC entry 4810 (class 2606 OID 16458)
-- Name: puntajes puntajes_categoria_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.puntajes
    ADD CONSTRAINT puntajes_categoria_id_fkey FOREIGN KEY (categoria_id) REFERENCES public.categorias(id);


--
-- TOC entry 4811 (class 2606 OID 16453)
-- Name: puntajes puntajes_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.puntajes
    ADD CONSTRAINT puntajes_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id) ON DELETE CASCADE;


-- Completed on 2026-06-01 22:21:41

--
-- PostgreSQL database dump complete
--

\unrestrict cCg2SKUp7fv5KKPWCcox8HdTwM8FJLzbGVaCHvbMkbVOgdz0HjmP7syQLI7la3p

