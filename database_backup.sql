--
-- PostgreSQL database dump
--

\restrict AwjXmdpvoFO1uMne8papnd0hjzFdSVDNYYJM9USyuFwWT2IuN6Duqab9PYfaTdp

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-07-22 18:21:25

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
-- TOC entry 220 (class 1259 OID 16390)
-- Name: companies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.companies (
    id integer NOT NULL,
    name character varying(255) NOT NULL
);


ALTER TABLE public.companies OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16389)
-- Name: companies_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.companies_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.companies_id_seq OWNER TO postgres;

--
-- TOC entry 5060 (class 0 OID 0)
-- Dependencies: 219
-- Name: companies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.companies_id_seq OWNED BY public.companies.id;


--
-- TOC entry 222 (class 1259 OID 16399)
-- Name: employees; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.employees (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    role character varying(100) NOT NULL,
    company_id integer,
    manager_id integer
);


ALTER TABLE public.employees OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16398)
-- Name: employees_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.employees_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.employees_id_seq OWNER TO postgres;

--
-- TOC entry 5061 (class 0 OID 0)
-- Dependencies: 221
-- Name: employees_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.employees_id_seq OWNED BY public.employees.id;


--
-- TOC entry 226 (class 1259 OID 16431)
-- Name: feedback; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.feedback (
    id integer NOT NULL,
    employee_id integer,
    manager_id integer,
    month character varying(20) NOT NULL,
    submitted_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.feedback OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16430)
-- Name: feedback_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.feedback_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.feedback_id_seq OWNER TO postgres;

--
-- TOC entry 5062 (class 0 OID 0)
-- Dependencies: 225
-- Name: feedback_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.feedback_id_seq OWNED BY public.feedback.id;


--
-- TOC entry 228 (class 1259 OID 16451)
-- Name: feedback_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.feedback_items (
    id integer NOT NULL,
    feedback_id integer,
    parameter_id integer,
    score integer NOT NULL,
    reason text CONSTRAINT feedback_items_reasom_not_null NOT NULL
);


ALTER TABLE public.feedback_items OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16450)
-- Name: feedback_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.feedback_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.feedback_items_id_seq OWNER TO postgres;

--
-- TOC entry 5063 (class 0 OID 0)
-- Dependencies: 227
-- Name: feedback_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.feedback_items_id_seq OWNED BY public.feedback_items.id;


--
-- TOC entry 224 (class 1259 OID 16422)
-- Name: parameters; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.parameters (
    id integer NOT NULL,
    name character varying(100) NOT NULL
);


ALTER TABLE public.parameters OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16421)
-- Name: parameters_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.parameters_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.parameters_id_seq OWNER TO postgres;

--
-- TOC entry 5064 (class 0 OID 0)
-- Dependencies: 223
-- Name: parameters_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.parameters_id_seq OWNED BY public.parameters.id;


--
-- TOC entry 4876 (class 2604 OID 16393)
-- Name: companies id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.companies ALTER COLUMN id SET DEFAULT nextval('public.companies_id_seq'::regclass);


--
-- TOC entry 4877 (class 2604 OID 16402)
-- Name: employees id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees ALTER COLUMN id SET DEFAULT nextval('public.employees_id_seq'::regclass);


--
-- TOC entry 4879 (class 2604 OID 16434)
-- Name: feedback id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.feedback ALTER COLUMN id SET DEFAULT nextval('public.feedback_id_seq'::regclass);


--
-- TOC entry 4881 (class 2604 OID 16454)
-- Name: feedback_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.feedback_items ALTER COLUMN id SET DEFAULT nextval('public.feedback_items_id_seq'::regclass);


--
-- TOC entry 4878 (class 2604 OID 16425)
-- Name: parameters id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parameters ALTER COLUMN id SET DEFAULT nextval('public.parameters_id_seq'::regclass);


--
-- TOC entry 5046 (class 0 OID 16390)
-- Dependencies: 220
-- Data for Name: companies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.companies (id, name) FROM stdin;
1	Ashoka Textiles
2	Bright Path Consulting
\.


--
-- TOC entry 5048 (class 0 OID 16399)
-- Dependencies: 222
-- Data for Name: employees; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.employees (id, name, role, company_id, manager_id) FROM stdin;
1	Rohan	Manager	1	\N
2	Priya	Manager	1	1
3	Amit	Employee	1	2
4	Neha	Employee	1	2
5	Rahul	Employee	1	2
6	Sneha	Employee	1	2
7	Vikas	Employee	1	2
8	Anjali	Employee	1	2
9	Founder	Founder	2	\N
10	Employee 1	Employee	2	9
11	Employee 2	Employee	2	9
12	Employee 3	Employee	2	9
13	Employee 4	Employee	2	9
14	Employee 5	Employee	2	9
15	Employee 6	Employee	2	9
16	Employee 7	Employee	2	9
17	Employee 8	Employee	2	9
\.


--
-- TOC entry 5052 (class 0 OID 16431)
-- Dependencies: 226
-- Data for Name: feedback; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.feedback (id, employee_id, manager_id, month, submitted_at) FROM stdin;
1	3	2	July 2026	2026-07-22 18:12:04.005422
\.


--
-- TOC entry 5054 (class 0 OID 16451)
-- Dependencies: 228
-- Data for Name: feedback_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.feedback_items (id, feedback_id, parameter_id, score, reason) FROM stdin;
1	1	1	4	Takes responsibility and completes assigned tasks
2	1	2	5	Communicates clearly with the team
3	1	3	4	Delivers good quality work with few mistakes
4	1	4	3	Shows initiative but can improve further
5	1	5	5	Works well with teammates
\.


--
-- TOC entry 5050 (class 0 OID 16422)
-- Dependencies: 224
-- Data for Name: parameters; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.parameters (id, name) FROM stdin;
1	Ownership
2	Communication
3	Quality of Work
4	Initiative
5	Teamwork
\.


--
-- TOC entry 5065 (class 0 OID 0)
-- Dependencies: 219
-- Name: companies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.companies_id_seq', 2, true);


--
-- TOC entry 5066 (class 0 OID 0)
-- Dependencies: 221
-- Name: employees_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employees_id_seq', 17, true);


--
-- TOC entry 5067 (class 0 OID 0)
-- Dependencies: 225
-- Name: feedback_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.feedback_id_seq', 1, true);


--
-- TOC entry 5068 (class 0 OID 0)
-- Dependencies: 227
-- Name: feedback_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.feedback_items_id_seq', 5, true);


--
-- TOC entry 5069 (class 0 OID 0)
-- Dependencies: 223
-- Name: parameters_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.parameters_id_seq', 5, true);


--
-- TOC entry 4883 (class 2606 OID 16397)
-- Name: companies companies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.companies
    ADD CONSTRAINT companies_pkey PRIMARY KEY (id);


--
-- TOC entry 4885 (class 2606 OID 16407)
-- Name: employees employees_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_pkey PRIMARY KEY (id);


--
-- TOC entry 4891 (class 2606 OID 16461)
-- Name: feedback_items feedback_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.feedback_items
    ADD CONSTRAINT feedback_items_pkey PRIMARY KEY (id);


--
-- TOC entry 4889 (class 2606 OID 16439)
-- Name: feedback feedback_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.feedback
    ADD CONSTRAINT feedback_pkey PRIMARY KEY (id);


--
-- TOC entry 4887 (class 2606 OID 16429)
-- Name: parameters parameters_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parameters
    ADD CONSTRAINT parameters_pkey PRIMARY KEY (id);


--
-- TOC entry 4892 (class 2606 OID 16408)
-- Name: employees employees_company_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_company_id_fkey FOREIGN KEY (company_id) REFERENCES public.companies(id);


--
-- TOC entry 4893 (class 2606 OID 16413)
-- Name: employees employees_manager_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_manager_id_fkey FOREIGN KEY (manager_id) REFERENCES public.employees(id);


--
-- TOC entry 4894 (class 2606 OID 16440)
-- Name: feedback feedback_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.feedback
    ADD CONSTRAINT feedback_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.employees(id);


--
-- TOC entry 4896 (class 2606 OID 16462)
-- Name: feedback_items feedback_items_feedback_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.feedback_items
    ADD CONSTRAINT feedback_items_feedback_id_fkey FOREIGN KEY (feedback_id) REFERENCES public.feedback(id);


--
-- TOC entry 4897 (class 2606 OID 16467)
-- Name: feedback_items feedback_items_parameter_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.feedback_items
    ADD CONSTRAINT feedback_items_parameter_id_fkey FOREIGN KEY (parameter_id) REFERENCES public.parameters(id);


--
-- TOC entry 4895 (class 2606 OID 16445)
-- Name: feedback feedback_manager_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.feedback
    ADD CONSTRAINT feedback_manager_id_fkey FOREIGN KEY (manager_id) REFERENCES public.employees(id);


-- Completed on 2026-07-22 18:21:25

--
-- PostgreSQL database dump complete
--

\unrestrict AwjXmdpvoFO1uMne8papnd0hjzFdSVDNYYJM9USyuFwWT2IuN6Duqab9PYfaTdp

