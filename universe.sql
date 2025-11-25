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
-- Name: astronomer; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.astronomer (
    astronomer_id integer NOT NULL,
    name character varying(80) NOT NULL,
    nationality character varying(40),
    birth_year integer,
    death_year integer,
    famous_for text
);


ALTER TABLE public.astronomer OWNER TO freecodecamp;

--
-- Name: astronomer_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.astronomer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.astronomer_id_seq OWNER TO freecodecamp;

--
-- Name: astronomer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.astronomer_id_seq OWNED BY public.astronomer.astronomer_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(40) NOT NULL,
    type character varying(30),
    diameter_light_years numeric DEFAULT 0,
    distance_light_years numeric DEFAULT 0,
    number_of_stars_billions integer DEFAULT 0,
    has_black_hole boolean DEFAULT true
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(40) NOT NULL,
    planet_id integer,
    diameter_km numeric DEFAULT 0,
    distance_from_planet_km numeric DEFAULT 0,
    discovered_year integer,
    has_water boolean DEFAULT false,
    is_spherical boolean DEFAULT true,
    astronomer_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(40) NOT NULL,
    age_in_million_years integer NOT NULL,
    distance_from_earth numeric NOT NULL,
    description text NOT NULL,
    has_life boolean NOT NULL,
    star_id integer NOT NULL,
    diameter_km numeric DEFAULT 0 NOT NULL,
    mass_earth numeric DEFAULT 0 NOT NULL,
    orbital_period_days numeric DEFAULT 0 NOT NULL,
    has_rings boolean DEFAULT false NOT NULL,
    astronomer_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(40) NOT NULL,
    age_in_million_years integer,
    distance_from_earth numeric,
    is_spherical boolean,
    galaxy_id integer,
    astronomer_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: astronomer astronomer_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronomer ALTER COLUMN astronomer_id SET DEFAULT nextval('public.astronomer_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: astronomer; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.astronomer VALUES (1, 'Galileo Galilei', 'Italiana', 1564, 1642, 'Descubrió las 4 lunas grandes de Júpiter');
INSERT INTO public.astronomer VALUES (2, 'Christiaan Huygens', 'Neerlandesa', 1629, 1695, 'Descubrió Titán (Saturno) y los anillos');
INSERT INTO public.astronomer VALUES (3, 'Giovanni Cassini', 'Italiana/Francesa', 1625, 1712, 'Descubrió Jápeto, Rea, Tetis y Dione');
INSERT INTO public.astronomer VALUES (4, 'William Herschel', 'Británica/Alemana', 1738, 1822, 'Descubrió Urano y varias lunas');
INSERT INTO public.astronomer VALUES (5, 'Asaph Hall', 'Estadounidense', 1829, 1907, 'Descubrió Fobos y Deimos (Marte)');
INSERT INTO public.astronomer VALUES (6, 'Gerard Kuiper', 'Neerlandés/Estadounidense', 1905, 1973, 'Predijo el cinturón de Kuiper');
INSERT INTO public.astronomer VALUES (7, 'Clyde Tombaugh', 'Estadounidense', 1906, 1997, 'Descubrió Plutón (aunque ya no es planeta)');
INSERT INTO public.astronomer VALUES (8, 'Edwin Hubble', 'Estadounidense', 1889, 1953, 'Demostró que Andrómeda es otra galaxia');
INSERT INTO public.astronomer VALUES (9, 'Johannes Kepler', 'Alemana', 1571, 1630, 'Leyes del movimiento planetario');
INSERT INTO public.astronomer VALUES (10, 'NASA Exoplanet Team', 'Estadounidense', NULL, NULL, 'Descubrimiento de miles de exoplanetas (Kepler, TRAPPIST, etc.)');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Vía Láctea', 'espiral barrada', 100000, 0, 250, true);
INSERT INTO public.galaxy VALUES (2, 'Galaxia de Andrómeda', 'espiral', 220000, 2500000, 1000, true);
INSERT INTO public.galaxy VALUES (3, 'Galaxia del Sombrero', 'espiral', 60000, 29000000, 100, true);
INSERT INTO public.galaxy VALUES (4, 'TRAPPIST-1 Galaxy', 'espiral', 80000, 40000000, 200, true);
INSERT INTO public.galaxy VALUES (5, 'Kepler Galaxy', 'espiral', 80000, 40000000, 200, true);
INSERT INTO public.galaxy VALUES (6, 'Próxima Centauri Host Galaxy', 'espiral', 80000, 40000000, 200, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 3, 3474.8, 384400, -3000, false, true, NULL);
INSERT INTO public.moon VALUES (2, 'Fobos', 4, 22.2, 9376, 1877, false, false, NULL);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 12.4, 23460, 1877, false, false, NULL);
INSERT INTO public.moon VALUES (4, 'Io', 5, 3643, 421700, 1610, false, true, NULL);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 3122, 671000, 1610, true, true, NULL);
INSERT INTO public.moon VALUES (6, 'Ganimedes', 5, 5268, 1070400, 1610, true, true, NULL);
INSERT INTO public.moon VALUES (7, 'Calisto', 5, 4821, 1882700, 1610, true, true, NULL);
INSERT INTO public.moon VALUES (9, 'Rea', 6, 1528, 400000, 2020, false, true, NULL);
INSERT INTO public.moon VALUES (10, 'Jápeto', 6, 1436, 400000, 2020, false, true, NULL);
INSERT INTO public.moon VALUES (11, 'Dione', 6, 1123, 400000, 2020, false, true, NULL);
INSERT INTO public.moon VALUES (12, 'Tetis', 6, 1062, 400000, 2020, false, true, NULL);
INSERT INTO public.moon VALUES (13, 'Encélado', 6, 504, 238000, 1789, true, true, NULL);
INSERT INTO public.moon VALUES (14, 'Mimas', 6, 396, 400000, 2020, false, true, NULL);
INSERT INTO public.moon VALUES (15, 'Titania', 7, 1578, 400000, 2020, false, true, NULL);
INSERT INTO public.moon VALUES (16, 'Oberón', 7, 1523, 400000, 2020, false, true, NULL);
INSERT INTO public.moon VALUES (17, 'Umbriel', 7, 1169, 400000, 2020, false, true, NULL);
INSERT INTO public.moon VALUES (18, 'Tritón', 8, 2707, 354800, 1846, true, true, NULL);
INSERT INTO public.moon VALUES (19, 'Proxima b I', 10, 100, 400000, 2020, false, true, NULL);
INSERT INTO public.moon VALUES (20, 'TRAPPIST-1e I', 11, 100, 400000, 2020, false, true, NULL);
INSERT INTO public.moon VALUES (8, 'Titán', 6, 5149, 1219700, 1655, true, true, 2);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercurio', 4500, 91.7, 'El planeta más cercano al Sol, sin atmósfera significativa y con grandes variaciones de temperatura.', false, 1, 4879, 0.055, 88, false, NULL);
INSERT INTO public.planet VALUES (2, 'Venus', 4500, 41.4, 'Conocido como el "planeta infernal" por su efecto invernadero descontrolado y temperatura de 460 °C.', false, 1, 12104, 0.815, 225, false, NULL);
INSERT INTO public.planet VALUES (3, 'Tierra', 4540, 0.0, 'Nuestro hogar. El único planeta conocido con vida abundante y agua líquida en la superficie.', true, 1, 12742, 1.000, 365, false, NULL);
INSERT INTO public.planet VALUES (4, 'Marte', 4600, 78.0, 'El planeta rojo. Tiene la montaña más alta del sistema solar y evidencia de agua pasada.', false, 1, 6779, 0.107, 687, false, NULL);
INSERT INTO public.planet VALUES (5, 'Júpiter', 4600, 628.0, 'El gigante gaseoso más grande. Posee la Gran Mancha Roja y al menos 95 lunas confirmadas.', false, 1, 139820, 317.8, 4333, true, NULL);
INSERT INTO public.planet VALUES (6, 'Saturno', 4500, 1270.0, 'Famoso por sus espectaculares anillos de hielo y roca. Tiene más de 140 lunas.', false, 1, 116460, 95.2, 10759, true, NULL);
INSERT INTO public.planet VALUES (8, 'Neptuno', 4500, 4350.0, 'El planeta más ventoso del sistema solar, con velocidades de hasta 2100 km/h.', false, 1, 49244, 17.1, 60190, true, NULL);
INSERT INTO public.planet VALUES (7, 'Urano', 4500, 2720.0, 'Planeta inclinado 98° sobre su eje, lo que provoca estaciones extremas de 42 años cada una.', false, 1, 50724, 14.5, 30687, true, 4);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri b', 4000, 4.24, 'El exoplaneta más cercano a la Tierra, en la zona habitable de Próxima Centauri.', false, 2, 12000, 1.0, 11.2, false, 10);
INSERT INTO public.planet VALUES (11, 'TRAPPIST-1e', 7500, 39.6, 'Uno de los siete planetas del sistema TRAPPIST-1. Considerado muy prometedor para vida.', false, 3, 11800, 1.0, 6.1, false, 10);
INSERT INTO public.planet VALUES (9, 'Kepler-452b', 6000, 1400.0, 'Exoplaneta en zona habitable, apodado "Tierra 2.0". Orbita una estrella similar al Sol.', false, 4, 16000, 1.0, 365, false, 10);
INSERT INTO public.planet VALUES (12, 'HD 189733b', 1000, 6400.0, 'Gigante gaseoso azul con vientos extremos y lluvias de vidrio. Atmósfera bien estudiada.', false, 5, 140000, 1.0, 365, false, 10);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 4600, 0.0000158, true, 1, NULL);
INSERT INTO public.star VALUES (2, 'Próxima Centauri', 4800, 4.24, true, 1, NULL);
INSERT INTO public.star VALUES (3, 'TRAPPIST-1', 7500, 39.6, true, 1, NULL);
INSERT INTO public.star VALUES (4, 'Kepler-452', 6000, 1400.0, true, 1, NULL);
INSERT INTO public.star VALUES (5, 'HD 189733', 1000, 64.0, true, 1, NULL);
INSERT INTO public.star VALUES (6, 'Ross 248', 3500, 10.3, true, 1, NULL);


--
-- Name: astronomer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.astronomer_id_seq', 10, true);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 6, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 20, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 12, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 6, true);


--
-- Name: astronomer astro_name_unq; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronomer
    ADD CONSTRAINT astro_name_unq UNIQUE (name);


--
-- Name: astronomer astronomer_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronomer
    ADD CONSTRAINT astronomer_pkey PRIMARY KEY (astronomer_id);


--
-- Name: galaxy galaxy_name_unq; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unq UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_unique UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT name_unique UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_unq; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_unq UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon fk_moon_discovered_by; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_moon_discovered_by FOREIGN KEY (astronomer_id) REFERENCES public.astronomer(astronomer_id);


--
-- Name: planet fk_planet_discovered_by; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_discovered_by FOREIGN KEY (astronomer_id) REFERENCES public.astronomer(astronomer_id);


--
-- Name: star fk_star_discovered_by; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_discovered_by FOREIGN KEY (astronomer_id) REFERENCES public.astronomer(astronomer_id);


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

