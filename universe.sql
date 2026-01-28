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
    age_in_millions_of_years integer,
    distance_from_earth integer,
    diameter_in_km numeric(999,2),
    has_life boolean,
    is_spherical boolean,
    description text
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
    age_in_millions_of_years integer,
    distance_from_earth integer,
    diameter_in_km numeric(999,2),
    has_life boolean,
    is_spherical boolean,
    description text,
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
    age_in_millions_of_years integer,
    distance_from_earth integer,
    diameter_in_km numeric(999,2),
    has_life boolean,
    is_spherical boolean,
    description text,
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
-- Name: space_station; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.space_station (
    space_station_id integer NOT NULL,
    name character varying(60) NOT NULL,
    in_use boolean,
    description text,
    planet_id integer,
    moon_id integer
);


ALTER TABLE public.space_station OWNER TO freecodecamp;

--
-- Name: space_station_space_station_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.space_station_space_station_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.space_station_space_station_id_seq OWNER TO freecodecamp;

--
-- Name: space_station_space_station_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.space_station_space_station_id_seq OWNED BY public.space_station.space_station_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(60) NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth integer,
    diameter_in_km numeric(999,2),
    has_life boolean,
    is_spherical boolean,
    description text,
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
-- Name: space_station space_station_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_station ALTER COLUMN space_station_id SET DEFAULT nextval('public.space_station_space_station_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Via Lattea', 13600, 0, 100000000000000.00, true, true, 'La nostra galassia, una spirale barrata con centinaia di miliardi di stelle.');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000, 2537000, 220000000000000.00, false, true, 'La galassia più vicina alla Via Lattea, destinata a collidere con essa.');
INSERT INTO public.galaxy VALUES (3, 'Triangolo (M33)', 12000, 2730000, 60000000000.00, false, true, 'Una galassia a spirale più piccola, parte del Gruppo Locale.');
INSERT INTO public.galaxy VALUES (4, 'Sombrero (M104)', 13000, 29000000, 50000000000.00, false, true, 'Galassia a spirale con un nucleo molto luminoso e un disco prominente.');
INSERT INTO public.galaxy VALUES (5, 'Whirlpool (M51)', 400, 23000000, 76000000000.00, false, true, 'Famosa galassia a spirale con bracci molto definiti, interagisce con una galassia compagna.');
INSERT INTO public.galaxy VALUES (6, 'NGC 1300', 10000, 61000000, 110000000000.00, false, true, 'Una delle più belle galassie a spirale barrata, con una struttura molto regolare.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna-1', 4500, 0, 3474.00, false, true, 'Satellite naturale.', 1);
INSERT INTO public.moon VALUES (2, 'Luna-2', 4500, 0, 22.00, false, true, 'Piccolo satellite.', 2);
INSERT INTO public.moon VALUES (3, 'Luna-3', 4500, 0, 12.00, false, true, 'Luna esterna.', 3);
INSERT INTO public.moon VALUES (4, 'Luna-4', 4500, 0, 3121.00, false, true, 'Luna ghiacciata.', 4);
INSERT INTO public.moon VALUES (5, 'Luna-5', 4500, 0, 5268.00, false, true, 'Luna massiccia.', 5);
INSERT INTO public.moon VALUES (6, 'Luna-6', 200, 9, 1200.00, false, true, 'Luna rocciosa.', 6);
INSERT INTO public.moon VALUES (7, 'Luna-7', 200, 9, 800.00, false, true, 'Luna esterna.', 7);
INSERT INTO public.moon VALUES (8, 'Luna-8', 200, 9, 500.00, false, true, 'Piccolo satellite.', 8);
INSERT INTO public.moon VALUES (9, 'Luna-9', 200, 9, 1500.00, false, true, 'Luna massiccia.', 9);
INSERT INTO public.moon VALUES (10, 'Luna-10', 200, 9, 900.00, false, true, 'Luna ghiacciata.', 10);
INSERT INTO public.moon VALUES (11, 'Luna-11', 8, 642, 2000.00, false, true, 'Luna calda.', 11);
INSERT INTO public.moon VALUES (12, 'Luna-12', 8, 642, 1500.00, false, true, 'Luna instabile.', 12);
INSERT INTO public.moon VALUES (13, 'Luna-13', 8, 642, 900.00, false, true, 'Luna rocciosa.', 13);
INSERT INTO public.moon VALUES (14, 'Luna-14', 8, 642, 1800.00, false, true, 'Luna massiccia.', 14);
INSERT INTO public.moon VALUES (15, 'Luna-15', 8, 642, 1100.00, false, true, 'Luna ghiacciata.', 15);
INSERT INTO public.moon VALUES (16, 'Luna-16', 8, 642, 700.00, false, true, 'Luna interna.', 16);
INSERT INTO public.moon VALUES (17, 'Luna-17', 8, 642, 1600.00, false, true, 'Luna esterna.', 17);
INSERT INTO public.moon VALUES (18, 'Luna-18', 8, 642, 1000.00, false, true, 'Luna rocciosa.', 18);
INSERT INTO public.moon VALUES (19, 'Luna-19', 8, 642, 600.00, false, true, 'Piccolo satellite.', 19);
INSERT INTO public.moon VALUES (20, 'Luna-20', 8, 642, 500.00, false, true, 'Luna minore.', 20);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercurio', 4500, 0, 4879.00, false, true, 'Pianeta roccioso vicino alla stella.', 1);
INSERT INTO public.planet VALUES (2, 'Venere', 4500, 0, 12104.00, false, true, 'Atmosfera densa e temperature estreme.', 1);
INSERT INTO public.planet VALUES (3, 'Terra', 4500, 0, 12742.00, true, true, 'Unico pianeta noto con vita.', 1);
INSERT INTO public.planet VALUES (4, 'Marte', 4500, 0, 6779.00, false, true, 'Pianeta rosso con tracce di acqua passata.', 1);
INSERT INTO public.planet VALUES (5, 'Giove', 4500, 0, 139820.00, false, true, 'Gigante gassoso con molte lune.', 1);
INSERT INTO public.planet VALUES (6, 'Sirio-b1', 200, 9, 50000.00, false, true, 'Pianeta ipotetico in orbita attorno a Sirio.', 2);
INSERT INTO public.planet VALUES (7, 'Sirio-b2', 200, 9, 30000.00, false, true, 'Possibile pianeta esterno del sistema di Sirio.', 2);
INSERT INTO public.planet VALUES (8, 'Sirio-c1', 200, 9, 15000.00, false, true, 'Pianeta roccioso vicino alla stella.', 2);
INSERT INTO public.planet VALUES (9, 'Betel-1', 8, 642, 90000.00, false, true, 'Pianeta caldo vicino alla supergigante rossa.', 3);
INSERT INTO public.planet VALUES (10, 'Betel-2', 8, 642, 70000.00, false, true, 'Pianeta gassoso instabile.', 3);
INSERT INTO public.planet VALUES (11, 'Betel-3', 8, 642, 40000.00, false, true, 'Pianeta roccioso irradiato.', 3);
INSERT INTO public.planet VALUES (12, 'Andro-V1a', 9000, 2537000, 60000.00, false, true, 'Pianeta nella galassia di Andromeda.', 4);
INSERT INTO public.planet VALUES (13, 'Andro-V1b', 9000, 2537000, 45000.00, false, true, 'Pianeta esterno del sistema.', 4);
INSERT INTO public.planet VALUES (14, 'Andro-V1c', 9000, 2537000, 30000.00, false, true, 'Pianeta roccioso.', 4);
INSERT INTO public.planet VALUES (15, 'Andro-32a', 8000, 2537000, 55000.00, false, true, 'Pianeta massiccio nella regione esterna.', 5);
INSERT INTO public.planet VALUES (16, 'Andro-32b', 8000, 2537000, 35000.00, false, true, 'Pianeta gassoso.', 5);
INSERT INTO public.planet VALUES (17, 'Andro-32c', 8000, 2537000, 20000.00, false, true, 'Pianeta roccioso.', 5);
INSERT INTO public.planet VALUES (18, 'M51-1', 12000, 23000000, 80000.00, false, true, 'Pianeta ultraluminoso nella galassia Whirlpool.', 6);
INSERT INTO public.planet VALUES (19, 'M51-2', 12000, 23000000, 60000.00, false, true, 'Pianeta gassoso caldo.', 6);
INSERT INTO public.planet VALUES (20, 'M51-3', 12000, 23000000, 30000.00, false, true, 'Pianeta roccioso vicino alla stella.', 6);


--
-- Data for Name: space_station; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.space_station VALUES (1, 'ISS', true, 'La Stazione Spaziale Internazionale (ISS) è un grande laboratorio orbitante che viaggia attorno alla Terra a circa 400 km di altitudine. È abitata in modo continuativo dal 2000 e rappresenta una collaborazione tra diverse agenzie spaziali mondiali. A bordo si svolgono esperimenti scientifici in condizioni di microgravità, utili per la medicina, la fisica, la biologia e l’esplorazione spaziale futura.', 3, NULL);
INSERT INTO public.space_station VALUES (2, 'ISS-2', false, NULL, NULL, 3);
INSERT INTO public.space_station VALUES (3, 'ISS-3', false, 'false', 2, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sole', 4600, 0, 1392000.00, true, true, 'La nostra stella, fondamentale per la vita sulla Terra.', 1);
INSERT INTO public.star VALUES (2, 'Sirio', 242, 9, 2400000.00, false, true, 'La stella più luminosa del cielo notturno, parte di un sistema binario.', 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 10, 642, 1200000000.00, false, true, 'Supergigante rossa nella costellazione di Orione.', 1);
INSERT INTO public.star VALUES (4, 'V1 (Hubble Variable 1)', 10000, 2537000, 1000000000.00, false, true, 'Una delle prime stelle variabili osservate da Hubble in Andromeda.', 2);
INSERT INTO public.star VALUES (5, 'Andromeda Star 32', 8000, 2537000, 800000000.00, false, true, 'Stella massiccia situata nelle regioni esterne della galassia Andromeda.', 2);
INSERT INTO public.star VALUES (6, 'M51-ULS1', 12000, 23000000, 500000000.00, false, true, 'Stella ultraluminosa osservata nella galassia Whirlpool.', 5);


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

SELECT pg_catalog.setval('public.planet_planet_id_seq', 20, true);


--
-- Name: space_station_space_station_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.space_station_space_station_id_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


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
-- Name: space_station space_station_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_station
    ADD CONSTRAINT space_station_name_key UNIQUE (name);


--
-- Name: space_station space_station_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_station
    ADD CONSTRAINT space_station_pkey PRIMARY KEY (space_station_id);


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
-- Name: space_station space_station_moon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_station
    ADD CONSTRAINT space_station_moon_id_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- Name: space_station space_station_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_station
    ADD CONSTRAINT space_station_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

