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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    guesses integer NOT NULL,
    user_id integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: usernames_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.usernames_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.usernames_id_seq OWNER TO freecodecamp;

--
-- Name: usernames_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.usernames_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.usernames_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 5, 1);
INSERT INTO public.games VALUES (2, 267, 2);
INSERT INTO public.games VALUES (3, 881, 2);
INSERT INTO public.games VALUES (4, 962, 3);
INSERT INTO public.games VALUES (5, 300, 3);
INSERT INTO public.games VALUES (6, 513, 2);
INSERT INTO public.games VALUES (7, 205, 2);
INSERT INTO public.games VALUES (8, 498, 2);
INSERT INTO public.games VALUES (9, 1, 1);
INSERT INTO public.games VALUES (10, 136, 4);
INSERT INTO public.games VALUES (11, 536, 4);
INSERT INTO public.games VALUES (12, 242, 5);
INSERT INTO public.games VALUES (13, 116, 5);
INSERT INTO public.games VALUES (14, 559, 4);
INSERT INTO public.games VALUES (15, 649, 4);
INSERT INTO public.games VALUES (16, 863, 4);
INSERT INTO public.games VALUES (17, 403, 6);
INSERT INTO public.games VALUES (18, 62, 6);
INSERT INTO public.games VALUES (19, 452, 7);
INSERT INTO public.games VALUES (20, 960, 7);
INSERT INTO public.games VALUES (21, 495, 6);
INSERT INTO public.games VALUES (22, 736, 6);
INSERT INTO public.games VALUES (23, 514, 6);
INSERT INTO public.games VALUES (24, 616, 8);
INSERT INTO public.games VALUES (25, 423, 8);
INSERT INTO public.games VALUES (26, 945, 9);
INSERT INTO public.games VALUES (27, 732, 9);
INSERT INTO public.games VALUES (28, 439, 8);
INSERT INTO public.games VALUES (29, 750, 8);
INSERT INTO public.games VALUES (30, 789, 8);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'Kossi');
INSERT INTO public.users VALUES (2, 'user_1779502655050');
INSERT INTO public.users VALUES (3, 'user_1779502655049');
INSERT INTO public.users VALUES (4, 'user_1779502734193');
INSERT INTO public.users VALUES (5, 'user_1779502734192');
INSERT INTO public.users VALUES (6, 'user_1779502825325');
INSERT INTO public.users VALUES (7, 'user_1779502825324');
INSERT INTO public.users VALUES (8, 'user_1779502948552');
INSERT INTO public.users VALUES (9, 'user_1779502948551');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 30, true);


--
-- Name: usernames_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.usernames_id_seq', 9, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users usernames_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT usernames_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_username_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_username_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

