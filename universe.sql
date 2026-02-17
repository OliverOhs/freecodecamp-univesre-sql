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
-- Name: black_holes; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.black_holes (
    black_holes_id integer NOT NULL,
    name character varying(40) NOT NULL,
    description text
);


ALTER TABLE public.black_holes OWNER TO freecodecamp;

--
-- Name: black_holes_black_hole_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.black_holes_black_hole_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.black_holes_black_hole_id_seq OWNER TO freecodecamp;

--
-- Name: black_holes_black_hole_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.black_holes_black_hole_id_seq OWNED BY public.black_holes.black_holes_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(60) NOT NULL,
    description text NOT NULL,
    age_in_millions_of_years numeric,
    number_of_visited_by_humans integer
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
    name character varying(60) NOT NULL,
    has_life boolean,
    description text NOT NULL,
    age_in_millions_of_years numeric,
    number_of_visited_by_humans integer,
    planet_id integer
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
    name character varying(60) NOT NULL,
    has_life boolean,
    description text NOT NULL,
    age_in_millions_of_years numeric,
    number_of_visited_by_humans integer,
    star_id integer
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
    name character varying(60) NOT NULL,
    description text NOT NULL,
    age_in_millions_of_years numeric,
    number_of_visited_by_humans integer,
    galaxy_id integer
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
-- Name: black_holes black_holes_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes ALTER COLUMN black_holes_id SET DEFAULT nextval('public.black_holes_black_hole_id_seq'::regclass);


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
-- Data for Name: black_holes; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.black_holes VALUES (1, 'Sagittarius A*', 'Supermassive black hole located at the center of the Milky Way galaxy.');
INSERT INTO public.black_holes VALUES (2, 'M87*', 'Supermassive black hole in the Messier 87 galaxy; first black hole ever imaged directly in 2019.');
INSERT INTO public.black_holes VALUES (3, 'Cygnus X-1', 'One of the first strong black hole candidates discovered; located in the Milky Way.');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral galaxy containing our solar system.', 13600, 1);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major spiral galaxy to the Milky Way.', 10000, 0);
INSERT INTO public.galaxy VALUES (3, 'Triangulum Galaxy', 'Third-largest member of the Local Group of galaxies.', 12000, 0);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool Galaxy', 'Interacting grand-design spiral galaxy with a well-defined structure.', 11000, 0);
INSERT INTO public.galaxy VALUES (5, 'Sombrero Galaxy', 'Galaxy with a bright nucleus and prominent dust lane resembling a sombrero.', 13000, 0);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'Satellite galaxy of the Milky Way visible from the southern hemisphere.', 11000, 0);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', false, 'Earth''s natural satellite.', 4527, 1, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', false, 'Inner moon of Mars; irregularly shaped and heavily cratered.', 4500, 0, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', false, 'Outer moon of Mars; small and irregular, with a smoother appearance than Phobos.', 4500, 0, 4);
INSERT INTO public.moon VALUES (4, 'Io', false, 'Volcanically active moon of Jupiter with intense tidal heating.', 4500, 0, 5);
INSERT INTO public.moon VALUES (5, 'Europa', false, 'Icy moon of Jupiter believed to have a subsurface ocean.', 4500, 0, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', false, 'Largest moon in the Solar System; has an intrinsic magnetic field.', 4500, 0, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', false, 'Heavily cratered moon of Jupiter with an ancient surface.', 4500, 0, 5);
INSERT INTO public.moon VALUES (8, 'Titan', false, 'Largest moon of Saturn with a thick nitrogen atmosphere and methane lakes.', 4500, 0, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', false, 'Icy moon of Saturn known for geysers ejecting water-ice and vapor.', 4500, 0, 6);
INSERT INTO public.moon VALUES (10, 'Rhea', false, 'Second-largest moon of Saturn; heavily cratered with a thin atmosphere.', 4500, 0, 6);
INSERT INTO public.moon VALUES (11, 'Iapetus', false, 'Moon of Saturn with a strong two-tone coloration and equatorial ridge.', 4500, 0, 6);
INSERT INTO public.moon VALUES (12, 'Dione', false, 'Moon of Saturn with bright ice cliffs and heavily cratered terrain.', 4500, 0, 6);
INSERT INTO public.moon VALUES (13, 'Tethys', false, 'Icy moon of Saturn with the large Odysseus crater and Ithaca Chasma.', 4500, 0, 6);
INSERT INTO public.moon VALUES (14, 'Proxima b-I', NULL, 'Fictional moon orbiting Proxima b, used for modeling purposes.', 4800, 0, 7);
INSERT INTO public.moon VALUES (15, 'Proxima b-II', NULL, 'Fictional outer moon of Proxima b, used for modeling purposes.', 4800, 0, 7);
INSERT INTO public.moon VALUES (16, 'Proxima c-I', NULL, 'Fictional moon orbiting Proxima c, used for modeling purposes.', 4800, 0, 8);
INSERT INTO public.moon VALUES (17, 'Proxima c-II', NULL, 'Fictional moon with a distant orbit around Proxima c, used for modeling purposes.', 4800, 0, 8);
INSERT INTO public.moon VALUES (18, 'Sirius I-a', NULL, 'Fictional moon orbiting Sirius I, used for modeling purposes.', 300, 0, 9);
INSERT INTO public.moon VALUES (19, 'Sirius I-b', NULL, 'Second fictional moon orbiting Sirius I, used for modeling purposes.', 300, 0, 9);
INSERT INTO public.moon VALUES (20, 'Andromeda-1a', NULL, 'Fictional moon orbiting Andromeda-1, used for modeling purposes.', 2000, 0, 11);
INSERT INTO public.moon VALUES (21, 'Magellanic-1a', NULL, 'Fictional moon orbiting Magellanic-1, used for modeling purposes.', 800, 0, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', false, 'Small rocky planet closest to the Sun.', 4500, 0, 1);
INSERT INTO public.planet VALUES (2, 'Venus', false, 'Rocky planet with a dense, hot atmosphere.', 4500, 0, 1);
INSERT INTO public.planet VALUES (3, 'Earth', true, 'Habitable rocky planet with liquid water on the surface.', 4540, 1, 1);
INSERT INTO public.planet VALUES (4, 'Mars', false, 'Cold desert world with evidence of ancient water activity.', 4600, 0, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', false, 'Largest gas giant with strong storms and many moons.', 4600, 0, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', false, 'Gas giant known for its prominent ring system.', 4500, 0, 1);
INSERT INTO public.planet VALUES (7, 'Proxima b', NULL, 'Exoplanet candidate in the habitable zone of Proxima Centauri.', 4800, 0, 2);
INSERT INTO public.planet VALUES (8, 'Proxima c', NULL, 'Candidate exoplanet orbiting Proxima Centauri with a longer period.', 4800, 0, 2);
INSERT INTO public.planet VALUES (9, 'Sirius I', NULL, 'Hypothetical rocky planet in the Sirius system used for modeling purposes.', 300, 0, 3);
INSERT INTO public.planet VALUES (10, 'Sirius II', NULL, 'Hypothetical ice giant in the Sirius system used for modeling purposes.', 300, 0, 3);
INSERT INTO public.planet VALUES (11, 'Andromeda-1', NULL, 'Fictional exoplanet orbiting a massive star in the Andromeda Galaxy.', 2000, 0, 4);
INSERT INTO public.planet VALUES (12, 'Magellanic-1', NULL, 'Fictional exoplanet orbiting a supergiant star in the Large Magellanic Cloud.', 800, 0, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'G-type main-sequence star at the center of our solar system.', 4600, 1, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Red dwarf star and the closest known star to the Sun.', 4500, 0, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 'Brightest star in the night sky located in the constellation Canis Major.', 300, 0, 1);
INSERT INTO public.star VALUES (4, 'Andromeda Star A', 'Massive blue star located in the Andromeda Galaxy.', 2000, 0, 2);
INSERT INTO public.star VALUES (5, 'Triangulum Prime', 'Large young star located in the central region of the Triangulum Galaxy.', 1500, 0, 3);
INSERT INTO public.star VALUES (6, 'Magellanic Alpha', 'Bright supergiant star in the Large Magellanic Cloud.', 800, 0, 6);


--
-- Name: black_holes_black_hole_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.black_holes_black_hole_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: black_holes black_holes_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes
    ADD CONSTRAINT black_holes_pkey PRIMARY KEY (black_holes_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: black_holes uq_black_holes__name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes
    ADD CONSTRAINT uq_black_holes__name UNIQUE (name);


--
-- Name: galaxy uq_galaxy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT uq_galaxy_name UNIQUE (name);


--
-- Name: moon uq_moon_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT uq_moon_name UNIQUE (name);


--
-- Name: planet uq_planet_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT uq_planet_name UNIQUE (name);


--
-- Name: star uq_star_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT uq_star_name UNIQUE (name);


--
-- Name: star fk_galaxy_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_galaxy_id FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: planet fk_star_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_star_id FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: moon planet_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT planet_id FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- PostgreSQL database dump complete
--

