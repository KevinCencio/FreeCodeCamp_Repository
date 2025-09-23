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
    name character varying(30),
    type text,
    age integer,
    distance_from_earth numeric(20,3) NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30),
    type text,
    is_a_sphere boolean,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: nebulae; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.nebulae (
    nebulae_id integer NOT NULL,
    name character varying(30),
    type text,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.nebulae OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30),
    type text,
    has_life boolean,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30),
    type text,
    age integer,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky way', 'Barred spiral', 13610, 0.000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Barred spiral', 10010, 2.537);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 10000, 2.723);
INSERT INTO public.galaxy VALUES (4, 'Sagittarius', 'Dwarf elliptical', 13500, 0.065);
INSERT INTO public.galaxy VALUES (5, 'Large Magellanic Cloud', 'Dwarf spiral', 11010, 0.158);
INSERT INTO public.galaxy VALUES (6, 'Ursa Minor Dwarf', 'Dwarf spheroidal', 14000, 0.225);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Natural Satellite', true, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Natural Satellite', false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Natural Satellite', false, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Natural Satellite', true, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Natural Satellite', true, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Natural Satellite', true, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Natural Satellite', true, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 'Natural Satellite', true, 6);
INSERT INTO public.moon VALUES (9, 'Rhea', 'Natural Satellite', true, 6);
INSERT INTO public.moon VALUES (10, 'Iapetus', 'Natural Satellite', true, 6);
INSERT INTO public.moon VALUES (11, 'Dione', 'Natural Satellite', true, 6);
INSERT INTO public.moon VALUES (12, 'Tethys', 'Natural Satellite', true, 6);
INSERT INTO public.moon VALUES (13, 'Enceladus', 'Natural Satellite', true, 6);
INSERT INTO public.moon VALUES (14, 'Mimas', 'Natural Satellite', true, 6);
INSERT INTO public.moon VALUES (15, 'Miranda', 'Natural Satellite', true, 7);
INSERT INTO public.moon VALUES (16, 'Ariel', 'Natural Satellite', true, 7);
INSERT INTO public.moon VALUES (17, 'Umbriel', 'Natural Satellite', true, 7);
INSERT INTO public.moon VALUES (18, 'Titania', 'Natural Satellite', true, 7);
INSERT INTO public.moon VALUES (19, 'Oberon', 'Natural Satellite', true, 7);
INSERT INTO public.moon VALUES (20, 'Triton', 'Natural Satellite', true, 8);


--
-- Data for Name: nebulae; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.nebulae VALUES (1, 'Orion Nebula', 'Diffuse Nebula', 1);
INSERT INTO public.nebulae VALUES (2, 'Coalsack Nebula', 'Dark Nebula', 1);
INSERT INTO public.nebulae VALUES (3, 'Horsehead Nebula', 'Dark Nebula', 1);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Rocky', false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Rocky', false, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Rocky', true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Rocky', false, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas giant', false, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas giant', false, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant', false, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Ice giant', false, 1);
INSERT INTO public.planet VALUES (9, 'Pluto', 'dwarf', false, 1);
INSERT INTO public.planet VALUES (10, 'Proxima b', 'Rocky exoplanet', false, 5);
INSERT INTO public.planet VALUES (11, 'Proxima c', 'Super-Earth exoplanet', false, 5);
INSERT INTO public.planet VALUES (12, 'Proxima d', 'Sub-Earth exoplanet', false, 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Yellow dwarf', 4600, 1);
INSERT INTO public.star VALUES (2, 'UY Scuti', 'Red supergiant', 4600, 1);
INSERT INTO public.star VALUES (3, 'AF Andromedae', 'Luminous blue variable', 3841, 2);
INSERT INTO public.star VALUES (4, 'B416', 'Blue supergiant', 5610, 3);
INSERT INTO public.star VALUES (6, 'S Doradus', 'Luminous blue variable', 4800, 5);
INSERT INTO public.star VALUES (5, 'Rigil Kentaurus', 'Yellow dwarf', 5500, 1);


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
-- Name: nebulae nebulae_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebulae
    ADD CONSTRAINT nebulae_name_key UNIQUE (name);


--
-- Name: nebulae nebulae_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebulae
    ADD CONSTRAINT nebulae_pkey PRIMARY KEY (nebulae_id);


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
-- Name: nebulae nebulae_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebulae
    ADD CONSTRAINT nebulae_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

