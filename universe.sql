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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(50) NOT NULL,
    size_km numeric(6,2),
    is_potentially_hazardous boolean NOT NULL,
    planet_id integer
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    galaxy_type character varying(30),
    is_spherical boolean NOT NULL,
    has_life boolean NOT NULL,
    number_of_stars integer,
    distance_from_earth numeric(10,2)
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
    description text,
    radius integer,
    age_in_millions_of_years integer,
    is_spherical boolean NOT NULL,
    has_life boolean NOT NULL,
    distance_from_earth numeric(10,2),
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
    name character varying(50) NOT NULL,
    description text,
    age_in_millions_of_years integer,
    mass integer,
    is_spherical boolean NOT NULL,
    has_life boolean NOT NULL,
    distance_from_earth numeric(10,2),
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
    name character varying(50) NOT NULL,
    description text,
    age_in_millions_of_years integer,
    temperature integer,
    is_spherical boolean NOT NULL,
    has_life boolean NOT NULL,
    distance_from_earth numeric(10,2),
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 945.00, true, 3);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 525.00, false, 4);
INSERT INTO public.asteroid VALUES (3, 'Pallas', 512.00, false, 5);
INSERT INTO public.asteroid VALUES (4, 'Hygiea', 430.00, false, 6);
INSERT INTO public.asteroid VALUES (5, 'Eunomia', 255.00, false, 7);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our galaxy', 'Spiral', true, false, 250000, 0.00);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest large galaxy', 'Spiral', true, false, 1000, 2537000.00);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Small spiral galaxy', 'Spiral', true, false, 400000, 3000000.00);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Famous spiral', 'Spiral', true, false, 10000, 23000.00);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Bright nucleus', 'Elliptical', true, false, 800000, 29000.00);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 'Supermassive black hole', 'Elliptical', true, false, 10000, 5000.00);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth''s moon', 1737, 4500, true, false, 1.00, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Mars moon', 11, 4500, true, false, 1.52, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Mars moon', 6, 4500, true, false, 1.52, 4);
INSERT INTO public.moon VALUES (4, 'Europa', 'Jupiter moon', 1560, 4500, true, false, 5.20, 5);
INSERT INTO public.moon VALUES (5, 'Ganymede', 'Jupiter moon', 2634, 4500, true, false, 5.20, 5);
INSERT INTO public.moon VALUES (6, 'Callisto', 'Jupiter moon', 2410, 4500, true, false, 5.20, 5);
INSERT INTO public.moon VALUES (7, 'Titan', 'Saturn moon', 2575, 4500, true, false, 9.58, 6);
INSERT INTO public.moon VALUES (8, 'Enceladus', 'Saturn moon', 252, 4500, true, false, 9.58, 6);
INSERT INTO public.moon VALUES (9, 'Mimas', 'Saturn moon', 198, 4500, true, false, 9.58, 6);
INSERT INTO public.moon VALUES (10, 'Io', 'Jupiter moon', 1821, 4500, true, false, 5.20, 5);
INSERT INTO public.moon VALUES (11, 'Tethys', 'Saturn moon', 531, 4500, true, false, 9.58, 6);
INSERT INTO public.moon VALUES (12, 'Dione', 'Saturn moon', 561, 4500, true, false, 9.58, 6);
INSERT INTO public.moon VALUES (13, 'Rhea', 'Saturn moon', 764, 4500, true, false, 9.58, 6);
INSERT INTO public.moon VALUES (14, 'Iapetus', 'Saturn moon', 735, 4500, true, false, 9.58, 6);
INSERT INTO public.moon VALUES (15, 'Oberon', 'Uranus moon', 761, 4500, true, false, 19.20, 7);
INSERT INTO public.moon VALUES (16, 'Titania', 'Uranus moon', 789, 4500, true, false, 19.20, 7);
INSERT INTO public.moon VALUES (17, 'Umbriel', 'Uranus moon', 584, 4500, true, false, 19.20, 7);
INSERT INTO public.moon VALUES (18, 'Ariel', 'Uranus moon', 579, 4500, true, false, 19.20, 7);
INSERT INTO public.moon VALUES (19, 'Miranda', 'Uranus moon', 235, 4500, true, false, 19.20, 7);
INSERT INTO public.moon VALUES (20, 'Charon', 'Pluto moon', 606, 4500, true, false, 39.00, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Closest to Sun', 4500, 330, true, false, 0.39, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Second planet', 4500, 486, true, false, 0.72, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Our home', 4500, 597, true, true, 1.00, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Red planet', 4500, 64, true, false, 1.52, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas giant', 4500, 189800, true, false, 5.20, 2);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Ringed planet', 4500, 56800, true, false, 9.58, 2);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant', 4500, 8680, true, false, 19.20, 2);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Ice giant', 4500, 10200, true, false, 30.05, 3);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', 'Exoplanet', 6000, 230, true, false, 600.00, 3);
INSERT INTO public.planet VALUES (10, 'Proxima b', 'Exoplanet', 4500, 1, true, false, 4.24, 4);
INSERT INTO public.planet VALUES (11, 'Gliese 667 Cc', 'Exoplanet', 7000, 5, true, false, 23.60, 4);
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1d', 'Exoplanet', 5000, 0, true, false, 39.00, 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Our star', 4600, 5778, true, false, 0.00, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Nearest star', 4500, 3042, true, false, 4.24, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 'Brightest star', 242, 9940, true, false, 8.60, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'Red supergiant', 8000, 3500, true, false, 642.50, 2);
INSERT INTO public.star VALUES (5, 'Rigel', 'Blue supergiant', 8700, 12100, true, false, 863.00, 2);
INSERT INTO public.star VALUES (6, 'Vega', 'Bright star', 455, 9602, true, false, 25.00, 3);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 5, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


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
-- Name: asteroid asteroid_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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

