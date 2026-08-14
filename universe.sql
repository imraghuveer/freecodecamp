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
-- Name: final_table; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.final_table (
    final_table_id integer NOT NULL,
    name character varying NOT NULL,
    number integer,
    number_2 integer NOT NULL,
    text text
);


ALTER TABLE public.final_table OWNER TO freecodecamp;

--
-- Name: final_table_final_tabel_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.final_table_final_tabel_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.final_table_final_tabel_id_seq OWNER TO freecodecamp;

--
-- Name: final_table_final_tabel_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.final_table_final_tabel_id_seq OWNED BY public.final_table.final_table_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying NOT NULL,
    galaxy_type text,
    age_in_millions_of_years integer NOT NULL,
    life_span integer,
    has_life boolean,
    distance_from_earth numeric,
    is_spherical boolean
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
    name character varying NOT NULL,
    star_type text,
    age integer NOT NULL,
    has_life boolean,
    distance_from_earth integer,
    is_spherical boolean,
    planet_id integer NOT NULL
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
    name character varying NOT NULL,
    star_type text,
    age integer NOT NULL,
    has_life boolean,
    distance_from_earth integer,
    is_spherical boolean,
    star_id integer NOT NULL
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
    name character varying NOT NULL,
    star_type text,
    age integer NOT NULL,
    has_life boolean,
    distance_from_earth integer,
    is_spherical boolean,
    galaxy_id integer NOT NULL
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
-- Name: final_table final_table_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.final_table ALTER COLUMN final_table_id SET DEFAULT nextval('public.final_table_final_tabel_id_seq'::regclass);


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
-- Data for Name: final_table; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.final_table VALUES (1, 'a', 1, 2, 'fdjkfhjdkfhdhgdhg');
INSERT INTO public.final_table VALUES (2, 'b', 3, 2, 'fdjkfhjdkfhdhgdhg');
INSERT INTO public.final_table VALUES (3, 'c', 3, 1, 'fdjkfhjdkfhdhgdhg');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'A', 'first', 30, 2000, true, 1005.0, false);
INSERT INTO public.galaxy VALUES (2, 'B', 'third', 30, 2000, true, 1005.0, false);
INSERT INTO public.galaxy VALUES (3, 'Z', 'third', 300, 200, true, 105.0, true);
INSERT INTO public.galaxy VALUES (5, 'S', 'second', 892, 99, false, 255.0, true);
INSERT INTO public.galaxy VALUES (7, 'D', 'second', 892, 99, true, 255.0, false);
INSERT INTO public.galaxy VALUES (8, 'E', 'second', 82, 9, true, 25.0, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'm1', 'Moon', 5, true, 79, false, 4);
INSERT INTO public.moon VALUES (3, 'm2', 'Moon', 5, true, 79, false, 2);
INSERT INTO public.moon VALUES (4, 'm3', 'Moon', 5, true, 79, false, 2);
INSERT INTO public.moon VALUES (5, 'm4', 'Moon', 5, true, 79, false, 2);
INSERT INTO public.moon VALUES (6, 'm5', 'Moon', 5, true, 79, false, 16);
INSERT INTO public.moon VALUES (7, 'm6', 'Moon', 5, true, 79, false, 14);
INSERT INTO public.moon VALUES (8, 'm7', 'Moon', 5, true, 79, false, 13);
INSERT INTO public.moon VALUES (9, 'm8', 'Moon', 5, true, 79, false, 9);
INSERT INTO public.moon VALUES (10, 'm9', 'Moon', 5, true, 79, false, 11);
INSERT INTO public.moon VALUES (11, 'm11', 'Moon', 5, true, 79, false, 11);
INSERT INTO public.moon VALUES (12, 'm10', 'Moon', 5, true, 79, false, 9);
INSERT INTO public.moon VALUES (13, 'm12', 'Moon', 5, true, 79, false, 5);
INSERT INTO public.moon VALUES (14, 'm13', 'Moon', 5, true, 79, false, 5);
INSERT INTO public.moon VALUES (16, 'm14', 'Moon', 5, true, 79, false, 7);
INSERT INTO public.moon VALUES (17, 'm15', 'Moon', 5, true, 79, false, 6);
INSERT INTO public.moon VALUES (18, 'm16', 'Moon', 5, true, 79, false, 6);
INSERT INTO public.moon VALUES (19, 'm17', 'Moon', 5, true, 79, false, 4);
INSERT INTO public.moon VALUES (20, 'm18', 'Moon', 5, true, 79, false, 3);
INSERT INTO public.moon VALUES (21, 'm19', 'Moon', 5, true, 79, false, 3);
INSERT INTO public.moon VALUES (22, 'm20', 'Moon', 5, true, 79, false, 3);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (2, 'P3', 'P99', 54, true, 79, false, 9);
INSERT INTO public.planet VALUES (3, 'P6', 'P99', 54, true, 79, false, 9);
INSERT INTO public.planet VALUES (4, 'P1', 'P99', 54, true, 79, false, 1);
INSERT INTO public.planet VALUES (5, 'P12', 'P99', 54, true, 79, false, 7);
INSERT INTO public.planet VALUES (6, 'P2', 'P99', 54, true, 79, false, 7);
INSERT INTO public.planet VALUES (7, 'P20', 'P99', 54, true, 79, false, 6);
INSERT INTO public.planet VALUES (8, 'P11', 'P99', 54, true, 79, false, 1);
INSERT INTO public.planet VALUES (9, 'P4', 'P99', 54, true, 79, false, 8);
INSERT INTO public.planet VALUES (11, 'P124', 'P99', 54, true, 79, false, 3);
INSERT INTO public.planet VALUES (12, 'P14', 'P90', 54, true, 79, false, 4);
INSERT INTO public.planet VALUES (13, 'P10', 'P90', 54, true, 79, false, 8);
INSERT INTO public.planet VALUES (14, 'P0', 'P89', 5, true, 79, false, 8);
INSERT INTO public.planet VALUES (16, 'P21', 'P89', 5, true, 79, false, 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'E', 'bright', 82, true, 25, false, 1);
INSERT INTO public.star VALUES (3, 'S1', 'bright', 2, true, 92, false, 7);
INSERT INTO public.star VALUES (4, 'S9', 'dead', 2, false, 92, false, 7);
INSERT INTO public.star VALUES (6, 'S21', 'born', 19, true, 190, false, 8);
INSERT INTO public.star VALUES (7, 'S99', 'old', 91, true, 10, false, 3);
INSERT INTO public.star VALUES (8, 'S6', 'bright', 66, true, 35, false, 2);
INSERT INTO public.star VALUES (9, 'S3', 'bright', 54, true, 79, false, 5);


--
-- Name: final_table_final_tabel_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.final_table_final_tabel_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 22, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 16, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 9, true);


--
-- Name: final_table final_table_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.final_table
    ADD CONSTRAINT final_table_pkey PRIMARY KEY (final_table_id);


--
-- Name: final_table final_table_random_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.final_table
    ADD CONSTRAINT final_table_random_name_key UNIQUE (name);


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
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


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

