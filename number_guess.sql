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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: user_data; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.user_data (
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer
);


ALTER TABLE public.user_data OWNER TO freecodecamp;

--
-- Data for Name: user_data; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.user_data VALUES ('cheez', 1, 1);
INSERT INTO public.user_data VALUES ('aj', 1, 9);
INSERT INTO public.user_data VALUES ('user_1775750554324', 2, 545);
INSERT INTO public.user_data VALUES ('user_1775750554325', 5, 316);
INSERT INTO public.user_data VALUES ('user_1775751245469', 2, 614);
INSERT INTO public.user_data VALUES ('user_1775750582111', 2, 95);
INSERT INTO public.user_data VALUES ('user_1775751245470', 5, 309);
INSERT INTO public.user_data VALUES ('user_1775750582112', 5, 140);
INSERT INTO public.user_data VALUES ('user_1775750662302', 2, 372);
INSERT INTO public.user_data VALUES ('user_1775751263578', 2, 186);
INSERT INTO public.user_data VALUES ('user_1775750662303', 5, 34);
INSERT INTO public.user_data VALUES ('user_1775751263579', 5, 339);
INSERT INTO public.user_data VALUES ('user_1775750715037', 2, 153);
INSERT INTO public.user_data VALUES ('user_1775750715038', 5, 31);
INSERT INTO public.user_data VALUES ('user_1775750742908', 2, 194);
INSERT INTO public.user_data VALUES ('user_1775751285585', 2, 435);
INSERT INTO public.user_data VALUES ('user_1775750742909', 5, 539);
INSERT INTO public.user_data VALUES ('user_1775751285586', 5, 220);
INSERT INTO public.user_data VALUES ('user_1775750850316', 2, 207);
INSERT INTO public.user_data VALUES ('user_1775750850317', 5, 276);
INSERT INTO public.user_data VALUES ('user_1775750867062', 2, 114);
INSERT INTO public.user_data VALUES ('user_1775750867063', 5, 185);
INSERT INTO public.user_data VALUES ('cheez2', 1, 7);
INSERT INTO public.user_data VALUES ('user_1775751041077', 2, 35);
INSERT INTO public.user_data VALUES ('user_1775751041078', 5, 53);


--
-- Name: user_data user_data_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.user_data
    ADD CONSTRAINT user_data_pkey PRIMARY KEY (username);


--
-- PostgreSQL database dump complete
--

