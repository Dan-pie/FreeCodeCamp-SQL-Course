--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(60) NOT NULL,
    description text,
    type character varying(30),
    age_in_million_years integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    planet_id integer NOT NULL,
    name character varying(60) NOT NULL,
    size integer,
    distance_from_earth numeric(10,2)
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    star_id integer NOT NULL,
    name character varying(60) NOT NULL,
    is_spherical boolean,
    planet_types character varying(30),
    has_life boolean
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    galaxy_id integer NOT NULL,
    name character varying(60),
    age_in_millions_of_years integer,
    mass numeric(10,2),
    temperature_in_c integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: starship; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.starship (
    name character varying(60) NOT NULL,
    starship_id integer NOT NULL,
    description text
);


ALTER TABLE public.starship OWNER TO freecodecamp;

--
-- Name: starship_starship_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.starship_starship_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.starship_starship_id_seq OWNER TO freecodecamp;

--
-- Name: starship_starship_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.starship_starship_id_seq OWNED BY public.starship.starship_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Name: starship starship_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.starship ALTER COLUMN starship_id SET DEFAULT nextval('public.starship_starship_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Via Lactea', 'Galaxia espiral que abriga o Sistema Solar e bilhões de estrelas, planetas e poeira cosmica.', 'Espiral', NULL);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Maior galaxia proxima da Via Lactea, prevista para colidir com ela no futuro distante.', 'Espiral', NULL);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Galaxia espiral menor do Grupo Local, proxima de Andromeda.', 'Espiral', NULL);
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 'Galaxia eliptica gigante com um buraco negro supermassivo ativo em seu centro.', 'Eliptica', NULL);
INSERT INTO public.galaxy VALUES (5, 'Grande Nuvem de Magalhaes', 'Galaxia irregular satelite da Via Lactea, visivel no hemisferio sul.', 'Irregular', NULL);
INSERT INTO public.galaxy VALUES (6, 'Pequena Nuvem de Magalhaes', 'Galaxia irregular menor, tambem satelite da Via Lactea.', 'Irregular', NULL);
INSERT INTO public.galaxy VALUES (7, 'Sombrero', 'Galaxia com um nucleo brilhante e formato semelhante a um chapeu, rica em estrelas antigas.', 'Espiral', NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (41, 3, 'Lua', 3474, 0.38);
INSERT INTO public.moon VALUES (42, 3, 'Luna II', 1200, 0.40);
INSERT INTO public.moon VALUES (43, 4, 'Phobos', 22, 0.00);
INSERT INTO public.moon VALUES (44, 4, 'Deimos', 12, 0.00);
INSERT INTO public.moon VALUES (45, 5, 'Andro Moon I', 1500, 2500000.00);
INSERT INTO public.moon VALUES (46, 5, 'Andro Moon II', 900, 2600000.00);
INSERT INTO public.moon VALUES (47, 6, 'Andro Moon III', 1100, 2550000.00);
INSERT INTO public.moon VALUES (48, 7, 'Tri Moon I', 800, 3000000.00);
INSERT INTO public.moon VALUES (49, 7, 'Tri Moon II', 600, 3100000.00);
INSERT INTO public.moon VALUES (50, 8, 'Tri Moon III', 700, 3050000.00);
INSERT INTO public.moon VALUES (51, 9, 'M87 Moon I', 2000, 53000000.00);
INSERT INTO public.moon VALUES (52, 9, 'M87 Moon II', 1800, 54000000.00);
INSERT INTO public.moon VALUES (53, 10, 'M87 Moon III', 1700, 53500000.00);
INSERT INTO public.moon VALUES (54, 11, 'Mag Moon I', 900, 160000.00);
INSERT INTO public.moon VALUES (55, 11, 'Mag Moon II', 850, 170000.00);
INSERT INTO public.moon VALUES (56, 12, 'Mag Moon III', 950, 165000.00);
INSERT INTO public.moon VALUES (57, 13, 'Mag Moon IV', 1000, 180000.00);
INSERT INTO public.moon VALUES (58, 14, 'Sombrero Moon I', 2100, 29000000.00);
INSERT INTO public.moon VALUES (59, 14, 'Sombrero Moon II', 1900, 29500000.00);
INSERT INTO public.moon VALUES (60, 14, 'Sombrero Moon III', 1700, 30000000.00);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (3, 1, 'Terra', true, 'Rochoso', true);
INSERT INTO public.planet VALUES (4, 1, 'Marte', true, 'Rochoso', false);
INSERT INTO public.planet VALUES (5, 2, 'Andromeda B', true, 'Gasoso', false);
INSERT INTO public.planet VALUES (6, 2, 'Andromeda C', true, 'Rochoso', false);
INSERT INTO public.planet VALUES (7, 3, 'Triangulum X', true, 'Rochoso', false);
INSERT INTO public.planet VALUES (8, 3, 'Triangulum Y', true, 'Gasoso', false);
INSERT INTO public.planet VALUES (9, 4, 'M87 Prime', true, 'Gasoso', false);
INSERT INTO public.planet VALUES (10, 4, 'M87 Beta', true, 'Rochoso', false);
INSERT INTO public.planet VALUES (11, 5, 'Magalhaes I', true, 'Rochoso', false);
INSERT INTO public.planet VALUES (12, 5, 'Magalhaes II', true, 'Gasoso', false);
INSERT INTO public.planet VALUES (13, 6, 'Magalhaes III', true, 'Rochoso', false);
INSERT INTO public.planet VALUES (14, 7, 'Sombrero I', true, 'Gasoso', false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 'Sol', 4600, 1.00, 5500);
INSERT INTO public.star VALUES (2, 2, 'Proxima Andromedae', 5000, 1.10, 6000);
INSERT INTO public.star VALUES (3, 3, 'Triangulum Prime', 3000, 0.90, 4800);
INSERT INTO public.star VALUES (4, 4, 'M87 Star A', 8000, 2.50, 10000);
INSERT INTO public.star VALUES (5, 5, 'Magalhaes Alpha', 2000, 0.70, 4500);
INSERT INTO public.star VALUES (6, 6, 'Magalhaes Beta', 2500, 0.80, 4700);
INSERT INTO public.star VALUES (7, 7, 'Sombrero Core', 7000, 1.80, 7500);


--
-- Data for Name: starship; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.starship VALUES ('Explorer I', 1, 'Nave de exploracao usada para mapear galaxias distantes.');
INSERT INTO public.starship VALUES ('Orion X', 2, 'Nave de combate avancada equipada com tecnologia de ponta.');
INSERT INTO public.starship VALUES ('Nebula Runner', 3, 'Nave rapida utilizada para transporte e missoes furtivas.');


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 60, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 14, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: starship_starship_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.starship_starship_id_seq', 3, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key1 UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: starship starship_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.starship
    ADD CONSTRAINT starship_name_key UNIQUE (name);


--
-- Name: starship starship_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.starship
    ADD CONSTRAINT starship_pkey PRIMARY KEY (starship_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

