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
-- Name: cluster; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.cluster (
    cluster_id integer NOT NULL,
    name character varying(50) NOT NULL,
    type text NOT NULL,
    density numeric(5,2) NOT NULL
);


ALTER TABLE public.cluster OWNER TO freecodecamp;

--
-- Name: clusters_cluster_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.clusters_cluster_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.clusters_cluster_id_seq OWNER TO freecodecamp;

--
-- Name: clusters_cluster_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.clusters_cluster_id_seq OWNED BY public.cluster.cluster_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    discovery_year integer NOT NULL,
    distance_ly integer NOT NULL,
    type text NOT NULL,
    is_active boolean NOT NULL,
    mass_solar numeric(5,2)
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
    name character varying(50) NOT NULL,
    discovery_year integer NOT NULL,
    distance_ly integer NOT NULL,
    type text NOT NULL,
    is_active boolean NOT NULL,
    planet_id integer,
    mass_solar numeric(5,2)
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: mon_mon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.mon_mon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.mon_mon_id_seq OWNER TO freecodecamp;

--
-- Name: mon_mon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.mon_mon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    discovery_year integer NOT NULL,
    distance_ly integer NOT NULL,
    type text NOT NULL,
    is_active boolean NOT NULL,
    star_id integer,
    mass_solar numeric(5,2)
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
    name character varying(50) NOT NULL,
    discovery_year integer NOT NULL,
    distance_ly integer NOT NULL,
    type text NOT NULL,
    is_active boolean NOT NULL,
    galaxy_id integer,
    mass_solar numeric(5,2)
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_start_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_start_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_start_id_seq OWNER TO freecodecamp;

--
-- Name: star_start_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_start_id_seq OWNED BY public.star.star_id;


--
-- Name: cluster cluster_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cluster ALTER COLUMN cluster_id SET DEFAULT nextval('public.clusters_cluster_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.mon_mon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_start_id_seq'::regclass);


--
-- Data for Name: cluster; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.cluster VALUES (1, 'Virgo Cluster', 'Galaxy Cluster', 1.45);
INSERT INTO public.cluster VALUES (2, 'Pleiades', 'Open Star Cluster', 0.85);
INSERT INTO public.cluster VALUES (3, 'Omega Centauri', 'Globular Cluster', 2.30);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 1610, 0, 'Spiral', true, 1.50);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 964, 2537000, 'Spiral', true, 1.23);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 1654, 3000000, 'Spiral', true, 0.50);
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 1781, 53000000, 'Elliptical', true, 6.70);
INSERT INTO public.galaxy VALUES (5, 'Large Magellanic Cloud', 964, 163000, 'Irregular', true, 0.10);
INSERT INTO public.galaxy VALUES (6, 'Small Magellanic Cloud', 964, 200000, 'Irregular', false, 0.07);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 0, 0, 'Natural Satellite', true, 3, 0.00);
INSERT INTO public.moon VALUES (2, 'Phobos', 1877, 0, 'Natural Satellite', true, 4, 0.00);
INSERT INTO public.moon VALUES (3, 'Deimos', 1877, 0, 'Natural Satellite', true, 4, 0.00);
INSERT INTO public.moon VALUES (4, 'Io', 1610, 0, 'Volcanic Moon', true, 5, 0.00);
INSERT INTO public.moon VALUES (5, 'Europa', 1610, 0, 'Icy Moon', true, 5, 0.00);
INSERT INTO public.moon VALUES (6, 'Ganymede', 1610, 0, 'Icy Moon', true, 5, 0.00);
INSERT INTO public.moon VALUES (7, 'Callisto', 1610, 0, 'Icy Moon', true, 5, 0.00);
INSERT INTO public.moon VALUES (8, 'Titan', 1655, 0, 'Atmospheric Moon', true, 6, 0.00);
INSERT INTO public.moon VALUES (9, 'Enceladus', 1789, 0, 'Icy Moon', true, 6, 0.00);
INSERT INTO public.moon VALUES (10, 'Rhea', 1672, 0, 'Icy Moon', true, 6, 0.00);
INSERT INTO public.moon VALUES (11, 'Iapetus', 1671, 0, 'Icy Moon', true, 6, 0.00);
INSERT INTO public.moon VALUES (12, 'Mimas', 1789, 0, 'Icy Moon', true, 6, 0.00);
INSERT INTO public.moon VALUES (13, 'Triton', 1846, 0, 'Captured Moon', true, 8, 0.00);
INSERT INTO public.moon VALUES (14, 'Charon', 1978, 0, 'Binary Moon', true, 9, 0.00);
INSERT INTO public.moon VALUES (15, 'Nix', 2005, 0, 'Natural Satellite', true, 9, 0.00);
INSERT INTO public.moon VALUES (16, 'Hydra', 2005, 0, 'Natural Satellite', true, 9, 0.00);
INSERT INTO public.moon VALUES (17, 'Kepler-1625b I', 2018, 8100, 'Exomoon Candidate', false, 9, 0.00);
INSERT INTO public.moon VALUES (18, 'Dione', 1684, 0, 'Icy Moon', true, 6, 0.00);
INSERT INTO public.moon VALUES (19, 'Tethys', 1684, 0, 'Icy Moon', true, 6, 0.00);
INSERT INTO public.moon VALUES (20, 'Oberon', 1787, 0, 'Icy Moon', true, 7, 0.00);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1631, 0, 'Terrestrial', true, 1, 0.00);
INSERT INTO public.planet VALUES (2, 'Venus', 1610, 0, 'Terrestrial', true, 1, 0.00);
INSERT INTO public.planet VALUES (3, 'Earth', 0, 0, 'Terrestrial', true, 1, 0.00);
INSERT INTO public.planet VALUES (4, 'Mars', 1659, 0, 'Terrestrial', true, 1, 0.00);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1610, 0, 'Gas Giant', true, 1, 0.01);
INSERT INTO public.planet VALUES (6, 'Saturn', 1610, 0, 'Gas Giant', true, 1, 0.00);
INSERT INTO public.planet VALUES (7, 'Uranus', 1781, 0, 'Ice Giant', true, 1, 0.00);
INSERT INTO public.planet VALUES (8, 'Neptune', 1846, 0, 'Ice Giant', true, 1, 0.00);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', 2011, 620, 'Exoplanet', true, 2, 0.00);
INSERT INTO public.planet VALUES (10, 'Proxima b', 2016, 4, 'Exoplanet', true, 4, 0.00);
INSERT INTO public.planet VALUES (11, 'HD 209458 b', 1999, 159, 'Hot Jupiter', true, 3, 0.01);
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1e', 2017, 39, 'Exoplanet', true, 5, 0.00);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 0, 0, 'G-type Main-Sequence', true, 1, 1.00);
INSERT INTO public.star VALUES (2, 'Sirius', 1862, 8, 'A-type Main-Sequence', true, 1, 2.02);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 1836, 642, 'Red Supergiant', true, 1, 11.60);
INSERT INTO public.star VALUES (4, 'Proxima Centauri', 1915, 4, 'Red Dwarf', true, 1, 0.12);
INSERT INTO public.star VALUES (5, 'Rigel', 1943, 860, 'Blue Supergiant', true, 1, 21.00);
INSERT INTO public.star VALUES (6, 'Vega', 1850, 25, 'A-type Main-Sequence', true, 2, 2.14);


--
-- Name: clusters_cluster_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.clusters_cluster_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: mon_mon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.mon_mon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_start_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_start_id_seq', 6, true);


--
-- Name: cluster clusters_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cluster
    ADD CONSTRAINT clusters_pkey PRIMARY KEY (cluster_id);


--
-- Name: galaxy galaxy_field; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_field UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon mon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT mon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_field; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_field UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: cluster unique_field; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cluster
    ADD CONSTRAINT unique_field UNIQUE (name);


--
-- Name: moon unique_moon_field; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT unique_moon_field UNIQUE (name);


--
-- Name: planet unique_planet_field; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_planet_field UNIQUE (name);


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


