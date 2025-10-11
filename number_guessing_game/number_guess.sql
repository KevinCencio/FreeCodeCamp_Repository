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

DROP DATABASE guess_game;
--
-- Name: guess_game; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE guess_game WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE guess_game OWNER TO freecodecamp;

\connect guess_game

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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    username character varying(22) NOT NULL,
    games_played integer NOT NULL,
    best_game integer NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES ('user_1760101749754', 2, 1);
INSERT INTO public.users VALUES ('user_1760101749755', 5, 1);
INSERT INTO public.users VALUES ('', 0, 0);
INSERT INTO public.users VALUES ('', 0, 0);
INSERT INTO public.users VALUES ('', 0, 0);
INSERT INTO public.users VALUES ('', 0, 0);
INSERT INTO public.users VALUES ('', 0, 0);
INSERT INTO public.users VALUES ('', 0, 0);
INSERT INTO public.users VALUES ('', 0, 0);
INSERT INTO public.users VALUES ('', 0, 0);
INSERT INTO public.users VALUES ('', 0, 0);
INSERT INTO public.users VALUES ('', 0, 0);
INSERT INTO public.users VALUES ('', 0, 0);
INSERT INTO public.users VALUES ('', 0, 0);
INSERT INTO public.users VALUES ('', 0, 0);
INSERT INTO public.users VALUES ('', 0, 0);
INSERT INTO public.users VALUES ('', 0, 0);
INSERT INTO public.users VALUES ('user_1760105599834', 0, 0);
INSERT INTO public.users VALUES ('user_1760105599833', 0, 0);
INSERT INTO public.users VALUES ('user_1760105625946', 0, 0);
INSERT INTO public.users VALUES ('user_1760105625945', 0, 0);
INSERT INTO public.users VALUES ('user_1760105633966', 0, 0);
INSERT INTO public.users VALUES ('user_1760105633965', 0, 0);
INSERT INTO public.users VALUES ('user_1760105642599', 1, 1);
INSERT INTO public.users VALUES ('user_1760105642598', 1, 1);
INSERT INTO public.users VALUES ('user_1760105644657', 1, 1);
INSERT INTO public.users VALUES ('user_1760105644656', 1, 1);
INSERT INTO public.users VALUES ('jau', 1, 1);
INSERT INTO public.users VALUES ('user_1760105682840', 1, 1);
INSERT INTO public.users VALUES ('user_1760105682839', 1, 1);
INSERT INTO public.users VALUES ('user_1760105873644', 3, 1);
INSERT INTO public.users VALUES ('user_1760105873645', 6, 1);
INSERT INTO public.users VALUES ('user_1760105955889', 3, 1);
INSERT INTO public.users VALUES ('user_1760105955890', 6, 1);
INSERT INTO public.users VALUES ('kevin', 2, 0);
INSERT INTO public.users VALUES ('user_1760106069790', 3, 1);
INSERT INTO public.users VALUES ('user_1760106069791', 6, 1);
INSERT INTO public.users VALUES ('user_1760197766435', 3, 1);
INSERT INTO public.users VALUES ('user_1760197766436', 6, 1);
INSERT INTO public.users VALUES ('user_1760197779353', 3, 1);
INSERT INTO public.users VALUES ('user_1760197779354', 6, 1);
INSERT INTO public.users VALUES ('user_1760197843421', 2, 220);
INSERT INTO public.users VALUES ('user_1760197843422', 5, 365);
INSERT INTO public.users VALUES ('user_1760197904825', 2, 396);
INSERT INTO public.users VALUES ('user_1760197904827', 5, 292);


--
-- PostgreSQL database dump complete
--

