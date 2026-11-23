-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : lun. 23 nov. 2026 à 18:00
-- Version du serveur : 10.11.16-MariaDB
-- Version de PHP : 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `movies_store1`
--

-- --------------------------------------------------------

--
-- Structure de la table `actors`
--

CREATE TABLE `actors` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `actors`
--

INSERT INTO `actors` (`id`, `name`, `photo`, `description`) VALUES
(1, 'Christian Bale', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTaaIiLmoi05p37YERqTnbpMP7QKCIZe4biek6v_NSOiQ&s=10', 'British actor best known for playing Batman in The Dark Knight trilogy.'),
(2, 'Heath Ledger', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTOb3R84go23wdqWIsVpTp2kyu05rgeL9HqxoMg2wDxcA&s=10', 'Australian actor famous for his unforgettable performance as the Joker in The Dark Knight.'),
(3, 'Leonardo DiCaprio', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTb3EMDP0ehHJH84X4Y5kTKh5tTGqZq4-UJVMtR89s9Ww&s=10', 'American actor known for Titanic, Inception, The Revenant and The Wolf of Wall Street.'),
(4, 'Tom Hardy', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRgVbdccvrL_FMzquzNs_P0Iy88PwMWC1UGadl7uUGyDw&s=10', 'English actor known for Mad Max: Fury Road, Venom and The Dark Knight Rises.'),
(5, 'Charlize Theron', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRoB8tWnQxdyqqLkwqacudYJ4Q6clKQQmadzKWbsVg01g&s', 'South African-American actress known for Mad Max: Fury Road and Atomic Blonde.'),
(6, 'Keanu Reeves', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCLRbGIShXKRccdGH7kBH_anRvJiUB7C3oaLPMnWDrHQ&s=10', 'Canadian actor famous for The Matrix and the John Wick film series.'),
(7, 'Michael Nyqvist', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHVSFeZbbL9JVGcZl7komKyh_ULUL9SSqx2LIZXhql2A&s=10', 'Swedish actor known for the original Millennium film series and Mission: Impossible – Ghost Protocol.'),
(8, 'Russell Crowe', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRcZvPlyZ_XFKJ_OWRGTIsA4n9sm2of3-I6NyfrN27HNw&s=10', 'New Zealand-born actor known for Gladiator, A Beautiful Mind and Robin Hood.'),
(9, 'Joaquin Phoenix', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQTTYWeclqZjBqkQzQoR_5OOb8JUbML62-Fz1DS0MhJcw&s', 'American actor known for Joker, Gladiator and Walk the Line.'),
(10, 'Robert Downey Jr.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTEZfp0WNL6jMZisz4LXfVXu8z2IuPM33JaqI5VLYZTRQ&s=10', 'American actor famous for playing Tony Stark in the Marvel Cinematic Universe.'),
(11, 'Chris Evans', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQbGHnZ0VRFuLCr92dUa0EQ0IdbWna0uXooDJhdKHNqFw&s=10', 'American actor best known for portraying Captain America in Marvel films.'),
(12, 'Tom Cruise', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS2zkSPYrERbs3wUkpGfqVY3cnKQw0PrjkJ1w62EOCnJA&s=10', 'American actor and producer famous for the Mission: Impossible and Top Gun franchises.'),
(13, 'Henry Cavill', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ8J3xpsEtXdVwn2hfKGfCDrcAygl_Av3GezRWwBGrzlw&s=10', 'British actor known for playing Superman and starring in The Witcher.'),
(14, 'Laurence Fishburne', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCwdP7PqFLnFZvbtS2iaI3VciDlcYiCIPSU0m_rkQ1mQ&s=10', 'American actor known for playing Morpheus in The Matrix trilogy.'),
(15, 'Miles Teller', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTi-SKvbg0J5CQuJh1S9dVlMSvRL0dDxyzAJeWUa-OxPg&s', 'American actor known for Whiplash, Divergent and Top Gun: Maverick.'),
(16, 'Chadwick Boseman', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3ijYPXT5Q-Jwnqapigh9un6m-zJ2aXoGiZOZVwpKqeQ&s=10', 'American actor remembered for playing Black Panther in the Marvel Cinematic Universe.'),
(17, 'Michael B. Jordan', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSpQ90ciKQoDjvSf3tAMcYTRPjQduuubr-sbB8n_grqGg&s=10', 'American actor known for Creed, Black Panther and Fruitvale Station.'),
(18, 'Tim Robbins', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQk6Hk48g7yVxODcqPoxrBqGVAAMLLvOmrPhgkfo7T7Bw&s=10', 'American actor known for The Shawshank Redemption and Mystic River.'),
(19, 'Morgan Freeman', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8Ve__mkMnsc5OzpCTLt6XehHLx-7-lpwZ0kvcRdyJfQ&s=10', 'American actor known for The Shawshank Redemption, Se7en and Million Dollar Baby.'),
(20, 'Tom Hanks', 'https://commons.wikimedia.org/wiki/Special:FilePath/Tom_Hanks_face.jpg', 'American actor and filmmaker, famous for Forrest Gump, Cast Away and Saving Private Ryan.'),
(21, 'Robin Wright', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRKMGGtO7RoD7koEsvbuAeAPcM7bsUNrWobp1NIEDP_PA&s=10', 'American actress known for Forrest Gump, Wonder Woman and House of Cards.'),
(22, 'Marlon Brando', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOkAYdIo-Js3HlYhxISHe9A-oqfC1ZNHlg1IErohWxLQ&s=10', 'Legendary American actor known for The Godfather and A Streetcar Named Desire.'),
(23, 'Al Pacino', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT7aKn4aUAyALAnsqBGhJn8JrtsRr0oJTv5UUAkvsT0iA&s=10', 'American actor famous for The Godfather trilogy, Scarface and Heat.'),
(24, 'Michael Clarke Duncan', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZGxcTajC3253B2UhJbYzjDIa8YOmJkDUIG8U7h0eStA&s', 'American actor remembered for his role as John Coffey in The Green Mile.'),
(25, 'Kate Winslet', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSMdSM57LEYv-aXUqHw_rVR6nb7RMRl2ejvSwaj_kS_SA&s=10', 'English actress known for Titanic, The Reader and Eternal Sunshine of the Spotless Mind.'),
(26, 'Jennifer Connelly', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTvDg_wt3gztCTysEn06JJuDNQObtZsyOKZZXKxu3iCdA&s=10', 'American actress known for A Beautiful Mind, Requiem for a Dream and Top Gun: Maverick.'),
(27, 'Will Smith', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQv1NeQkTw9yYbiDpzrzR9pWkSVRFBvkjoBBY8pNrZXNQ&s=10', 'American actor and producer known for Men in Black, The Pursuit of Happyness and I Am Legend.'),
(28, 'Jaden Smith', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8KbHFewU0El8oA1d0ogvqWTiq0HUj7_qSC8SXsZu_0A&s=10', 'American actor and musician known for The Pursuit of Happyness and The Karate Kid.'),
(29, 'J.K. Simmons', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS33jZjlVb5B-JxL2xWGLW1_zwq4wII-DxA6TD52Gf7oA&s=10', 'American actor known for Whiplash, Spider-Man and the television series Oz.'),
(30, 'Robert De Niro', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQlMz7dNSZTaH_9KRZ2nrGbKEXcNDEhT4zDkfNOI4wVTQ&s=10', 'Legendary American actor known for Taxi Driver, The Godfather Part II and Goodfellas.'),
(31, 'Jesse Eisenberg', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQIHls19EUO5lX6YmDpJdYkUuE_e5NKaLSZFolrJAs7gQ&s=10', 'American actor known for The Social Network, Zombieland and Now You See Me.'),
(32, 'Andrew Garfield', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTO-CIj_TCgctHF286-A2aVnNG2gcPEnGlgXVVz1OlaDw&s=10', 'British-American actor known for The Amazing Spider-Man, Hacksaw Ridge and Tick, Tick... Boom!'),
(33, 'Tim Allen', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSk82YTbXk_PgAonM0wecZzGkJJ26sXSaDCnDoJIuzt5Q&s=10', 'American actor and voice actor, known for Toy Story.'),
(34, 'Albert Brooks', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR6Bl3CKHdcd7ytMUOXPzxNDoXUWUTi5Ps9vSij312XLA&s=10', 'American actor and voice actor, known for Finding Nemo.'),
(35, 'Ellen DeGeneres', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSSdSJ89-MNjjOnhN8c8lHlhzk6IHyjdGrhX-Sz38rxow&s=10', 'American comedian and actress, voice of Dory in Finding Nemo.'),
(36, 'Matthew Broderick', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQaPF_DaW4Olepii1Hx8q6lN8LUnfcRYRTFFFlUjit2rQ&s=10', 'American actor, voice of Simba in The Lion King.'),
(37, 'James Earl Jones', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS5zRGAXu5bGQ1Qtmv5Kll20H_yVSoxrYzC3Rcg6wUIag&s=10', 'American actor, voice of Mufasa in The Lion King.'),
(38, 'Kristen Bell', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQL2tI2EWK1MSOlUM6vv9k-z7_ximlAI1yOZ40pBP9UjA&s', 'American actress, voice of Anna in Frozen.'),
(39, 'Idina Menzel', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCV4PzENPSNP4mTyyqBLE2PXjouGs8PurZSKypmGfV2Q&s=10', 'American actress and singer, voice of Elsa in Frozen.'),
(40, 'Mike Myers', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxjLDqQpV4Ub1xeEYEJMbD2KyFKSk-bm6rytBKQGqbPw&s=10', 'Canadian actor, voice of Shrek.'),
(41, 'Eddie Murphy', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_rYocNcIIYb5prBd7aaZNbz2MGr2VSBelSvbNe5ryzg&s=10', 'American actor and comedian, voice of Donkey in Shrek.'),
(42, 'Anthony Gonzalez', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQXjcxtqHhKhWvKHN_B6yZ0hb2Xq_OchliM7MiScUvpsw&s=10', 'American actor, voice of Miguel in Coco.'),
(43, 'Gael García Bernal', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTiABX_xdR6eEsrnSDBLuHP3dTRLarbEf9voIz4ofGkhw&s=10', 'Mexican actor, voice of Hector in Coco.'),
(44, 'John Goodman', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSf9v8718YhKd--Zg4H4tbuCV2llRAARKBN5UJtX_4i0g&s=10', 'American actor, voice of Sulley in Monsters Inc.'),
(45, 'Billy Crystal', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSwC7uo7ETKtTCM6W50W0K6WYyqZSgXqRWnpfPKYBSEiQ&s=10', 'American actor and comedian, voice of Mike in Monsters Inc.'),
(46, 'Amy Poehler', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUFvRFfbZDJD9y4XHr4QdBXvQHtmHIKdqCFcnOfNshbw&s=10', 'American actress, voice of Joy in Inside Out.'),
(47, 'Phyllis Smith', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcReitmDNx_94_RNGVyT3SyePFfLFHErKZaql15WucNbyQ&s=10', 'American actress, voice of Sadness in Inside Out.'),
(48, 'Ed Asner', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRSNwTaIzAOFvGt2BKudBtWOS3QEpeUD5ZfU9u_vnnD7g&s=10', 'American actor, voice of Carl in Up.'),
(49, 'Christopher Plummer', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT-8mWK47xkJYoOrXTo8KAIbRnGMQJzy33BPNX8TQ5goA&s=10', 'Canadian actor, voice of Charles Muntz in Up.'),
(50, 'Patton Oswalt', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSImDtD5YCp4tw0NUOaIwockpzsCy6cRRMLu4VeZx1fXA&s=10', 'American actor and comedian, voice of Remy in Ratatouille.'),
(51, 'Ian Holm', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTcYbaom30kkV4Wk7ccl-QEWkLXrQAYLk7ugr2tTODetw&s=10', 'British actor, voice of Skinner in Ratatouille.'),
(52, 'Ginnifer Goodwin', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ5bOlmFF_3pT_PYSnb447IP-8E4YvDqTwJVSFunRbgZg&s=10', 'American actress, voice of Judy Hopps in Zootopia.'),
(53, 'Jason Bateman', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQpv2qQlKbyAtv53IVjtxP40MGe4WtztsF7u5cE5edt8g&s=10', 'American actor, voice of Nick Wilde in Zootopia.'),
(54, 'Auliʻi Cravalho', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQauZWBjaVQTObl8_zEMNxVXJnYy_oyxRAztIF89a1xA&s=10', 'American actress, voice of Moana.'),
(55, 'Dwayne Johnson', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS1m8U8KMRZpPrs1SSaDCGwJAobKnT7ZtwzYGv9xqBIfg&s', 'American actor, voice of Maui in Moana.'),
(64, 'Matt Damon', 'https://commons.wikimedia.org/wiki/Special:FilePath/Matt_Damon.jpg', 'American actor, screenwriter and producer, known for Good Will Hunting, The Martian and the Jason Bourne films.'),
(65, 'Tom Holland', 'https://commons.wikimedia.org/wiki/Special:FilePath/TomHolland-byPhilipRomano.jpg', 'British actor known for playing Spider-Man in the Marvel Cinematic Universe and starring in Uncharted.'),
(66, 'Chris Pratt', 'https://commons.wikimedia.org/wiki/Special:FilePath/Chris_Pratt_2018.jpg', 'American actor known for Guardians of the Galaxy, Jurassic World and voicing Mario.'),
(67, 'Jaafar Jackson', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQXeinWnf71RcO73thyxK1SAtQ5qc0xc5qpQgx5nc5WFw&s=10', 'American actor, singer and dancer, known for portraying Michael Jackson in the biographical film Michael.'),
(68, 'Ryan Gosling', 'https://commons.wikimedia.org/wiki/Special:FilePath/Ryan-Thomas-Gosling.jpg', 'Canadian actor known for La La Land, Barbie, Drive and The Notebook.'),
(69, 'Meryl Streep', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQxfAITVYpBywtz1LMtwPkz9M9oqfY9o6RBC5Li_lx6VQ&s=10', 'American actress known for The Devil Wears Prada, Mamma Mia! and Sophies Choice.');

-- --------------------------------------------------------

--
-- Structure de la table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `movie_id` int(11) NOT NULL,
  `added_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `cart_items`
--

INSERT INTO `cart_items` (`id`, `user_id`, `movie_id`, `added_at`) VALUES
(58, 1, 11, '2026-11-21 22:30:09');

-- --------------------------------------------------------

--
-- Structure de la table `directors`
--

CREATE TABLE `directors` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `directors`
--

INSERT INTO `directors` (`id`, `name`, `photo`, `description`) VALUES
(1, 'Christopher Nolan', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT8G4BG9vQtRSx0Sitx4sQXvr2eLdfS0b7VBSD4p04Nig&s=10', 'British-American filmmaker known for Inception, Interstellar and The Dark Knight.'),
(2, 'George Miller', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTvoHYkrof1qaWStnFZFw6jjV9uOADKxkl_vz9Q5dSnyw&s=10', 'Australian filmmaker best known for the Mad Max film series and Happy Feet.'),
(3, 'Chad Stahelski', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCcPp0cRmv0L-MjX_As3265Stz5gFr2wHbx39M_ibVhg&s=10', 'American filmmaker and stunt coordinator known for directing the John Wick films.'),
(4, 'Ridley Scott', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSd0t5o7PFpVSywxdDOVbEFaBa3ltXSgN7Bh8xqIYb3lQ&s=10', 'British director known for Alien, Gladiator, Blade Runner and The Martian.'),
(5, 'Joss Whedon', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTQzZkfBdcX_hifZ76ad-QCQRToLck_WR-abbfoiIB_PQ&s=10', 'American filmmaker and screenwriter known for The Avengers and Buffy the Vampire Slayer.'),
(6, 'Christopher McQuarrie', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQMwqh7CO-r_0dJr-uXkUedtixndpTirIkMARYy72QwZQ&s=10', 'American filmmaker and screenwriter known for the Mission: Impossible film series.'),
(7, 'Lana Wachowski', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSKPEeyN7tolfIsoynXmdQS51cu7R3BuV2z1A2mouXwrA&s=10', 'American filmmaker known for co-creating The Matrix and directing science fiction films.'),
(8, 'Lilly Wachowski', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS5uLeZkdgHCiEqx92QP_0aJEuxv2sW_tVyoH-PL0Y_IQ&s=10', 'American filmmaker and screenwriter known for co-creating The Matrix.'),
(9, 'Joseph Kosinski', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSTmrPq2D2ICEb2SekTlim-hA6KtADtqV3ykbYxcPZ-qg&s=10', 'American filmmaker known for Top Gun: Maverick, Tron: Legacy and Oblivion.'),
(10, 'Ryan Coogler', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRP61d9WyHh5FODFDEQPa2gNYaVQQeT8NpQ7TccQNTRLg&s=10', 'American filmmaker known for Creed, Black Panther and Fruitvale Station.'),
(11, 'Frank Darabont', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS8Z9JGicjFp9yepNl_Yo0HoQoUXt9u5_CWAzw51S8BKA&s=10', 'American filmmaker and screenwriter known for The Shawshank Redemption and The Green Mile.'),
(12, 'Robert Zemeckis', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQSN7zmJKoyDjCbxuk6d76OUPAGVimzOB97G07-9iLlaA&s=10', 'American director known for Back to the Future, Forrest Gump and Cast Away.'),
(13, 'Francis Ford Coppola', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRsiZs6MTD9dxmJVGFs-NcVEVqR--n6pIhw8u2byCcCzQ&s=10', 'American filmmaker known for The Godfather trilogy and Apocalypse Now.'),
(14, 'James Cameron', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRuYZpbudIv9b-Lb1oMPTBqtX8K_v_gLHLsLcEEQXJeuQ&s=10', 'Canadian filmmaker known for Titanic, Avatar and The Terminator.'),
(15, 'Ron Howard', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHS54QF6SnNax8T3uIB54jvUIb5r7sPzcrcSK4dvWl2g&s=10', 'American director known for A Beautiful Mind, Apollo 13 and The Da Vinci Code.'),
(16, 'Gabriele Muccino', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTyh-TIjT7LZhpXvMyJmU4No1CSLWb0wCXNRwWpPWcAsw&s=10', 'Italian filmmaker known for The Pursuit of Happyness and Seven Pounds.'),
(17, 'Damien Chazelle', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHqxv-Zevi6Zg1fNWXPwANlGXi_eRwVNHoxkq61lHG8w&s=10', 'American filmmaker known for Whiplash, La La Land and Babylon.'),
(18, 'Todd Phillips', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQqGi-rns6SHBQu2QU-cyKi3Jlgllmzz8rR2-5PpJZpxw&s=10', 'American filmmaker known for The Hangover trilogy and Joker.'),
(19, 'David Fincher', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSxdU4I5o-Co9Y7T-H-BZXwu_gHvAIR3uTwot0RI0IpgA&s', 'American director known for Fight Club, Se7en, Gone Girl and The Social Network.'),
(20, 'John Lasseter', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRlPYL_0zLok22EIb7MuKZqPfynDQwen-vdqETYIrmYYQ&s=10', 'American animator and filmmaker known for Toy Story and Cars.'),
(21, 'Andrew Stanton', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQW_gvnp3mDBj3ZIqb9KW2423klpJ0TXgnhtfhlD-f9zQ&s=10', 'American filmmaker and animator known for Finding Nemo and WALL-E.'),
(22, 'Roger Allers', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUcoKdGFk1ELtT7lrQhogMn1qMcl7QvkdPewElGl71pg&s=10', 'American animation director and screenwriter known for The Lion King.'),
(23, 'Chris Buck', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTRdvsFbvW75BRLBVrpbBMT4dKxO0476OybICWsTbIjpA&s=10', 'American animation director known for Frozen and Tarzan.'),
(24, 'Vicky Jenson', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT3C9BHNk43v5cmY6sxRS-w-OEVhwfmKiQ1A_djPEZOEg&s=10', 'American filmmaker and animator known for Shrek and Shark Tale.'),
(25, 'Lee Unkrich', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRlWqnQVMKPk5IcsfEIcX60wd67aUIFoZ85WMUPb56nrw&s=10', 'American filmmaker and editor known for Toy Story 3, Coco and Finding Nemo.'),
(26, 'Pete Docter', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQExLNokUwwGiePp-b1B209SoLjxdukXEme572mB5TFaA&s=10', 'American film director, animator and screenwriter known for directing Up, Inside Out and Soul.'),
(27, 'Brad Bird', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTO1Zp-NOgpW10E-P6f8_cxbrzGrL0iERQiUOFb5qGOyA&s=10', 'American filmmaker and animator known for The Incredibles, Ratatouille and The Iron Giant.'),
(28, 'Bob Peterson', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTmnoUyBygieWWHX4GszVTdcWUPiakVWGfc4bykrv-WLw&s=10', 'American animator, screenwriter and director known for Up and Finding Nemo.'),
(29, 'Rich Moore', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcThkBTr3yn2u6CdycWhlCcxkembRQKAbPBZuJMgUqBQLw&s=10', 'American animation director known for Wreck-It Ralph and Zootopia.'),
(30, 'Ron Clements', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ2_v42Ors26Y8ZgPdC7-85wowK1pJXuabVilTWQ1atZg&s=10', 'American animation director known for The Little Mermaid, Aladdin and Moana.'),
(31, 'Pete Docter', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQExLNokUwwGiePp-b1B209SoLjxdukXEme572mB5TFaA&s=10', 'American filmmaker and Pixar executive known for Monsters, Inc., Up and Inside Out.'),
(32, 'Destin Daniel Cretton', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRQ0cZ7yK_o1k0jZsKEQygGOdBbgmmkz1hiqvjPfxuZCQ&s=10', 'American filmmaker known for Short Term 12, Just Mercy and Shang-Chi and the Legend of the Ten Rings.'),
(33, 'Aaron Horvath', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRk2WSXrjtusS3CifWAqkJSLQqzCYSp_sktqu13d6XhEg&s=10', 'American animator and director known for Teen Titans Go! and The Super Mario Bros. Movie.'),
(34, 'Antoine Fuqua', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSdAvw74gZKOqxgNbTCs5xxJBeAZAP7Bgbp889cUJQmOw&s=10', 'American film director known for Training Day, The Equalizer and Olympus Has Fallen.'),
(35, 'Phil Lord et Christopher Miller', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRROMVhSSMHN1c8E46z0bPvA8ZlzrQL7A8-fnQ_PxHoKQ&s=10', 'American filmmaking duo known for The LEGO Movie, 21 Jump Street and Spider-Man: Into the Spider-Verse.'),
(36, 'Takashi Yamazaki', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKaBega3kfD1tb0LGKXA1BYojZ9MfDr68tVRcVX8zpKw&s=10', 'Japanese filmmaker and visual effects artist known for Godzilla Minus One and Stand by Me Doraemon.'),
(39, 'David Frankel', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQpOTngdtDVtVDen9TH-Q0KBSYu3QkessGUNbEi2L251A&s=10', 'American film director known for The Devil Wears Prada, Marley and Me and Hope Springs.');

-- --------------------------------------------------------

--
-- Structure de la table `genres`
--

CREATE TABLE `genres` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `genres`
--

INSERT INTO `genres` (`id`, `name`) VALUES
(1, 'Action'),
(3, 'Animation'),
(5, 'Aventure'),
(2, 'Drama'),
(4, 'Famille');

-- --------------------------------------------------------

--
-- Structure de la table `movies`
--

CREATE TABLE `movies` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(500) DEFAULT NULL,
  `release_date` date DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `director_id` int(11) NOT NULL,
  `genre_id` int(11) NOT NULL,
  `is_kids` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `movies`
--

INSERT INTO `movies` (`id`, `title`, `description`, `image`, `release_date`, `price`, `director_id`, `genre_id`, `is_kids`) VALUES
(1, 'The Dark Knight', 'À Gotham City, Batman poursuit son combat contre la criminalité avec l aide du lieutenant Gordon et du procureur Harvey Dent. L apparition du Joker, un criminel imprévisible, plonge la ville dans le chaos et met à l épreuve les valeurs de ses habitants. Batman doit faire face à des choix difficiles pour protéger Gotham et préserver l espoir.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQd-hQu8kI8dz7XoTg5zBtdbrqURCVAAJ1f5-_JRRNR4A&s=10', '2008-07-18', 9.99, 1, 1, 0),
(2, 'Inception', 'Dom Cobb est un spécialiste du vol d informations qui pénètre dans les rêves de ses victimes pour accéder à leurs secrets. Un mystérieux employeur lui propose une mission presque impossible : implanter une idée dans l esprit d une personne. Pour réussir, Cobb réunit une équipe et doit affronter les dangers de son propre subconscient.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-8_uZWPkFTz_mlA8Jvr4nqI3rKFsOmoyhgPCbdsVL8w&s=10', '2010-07-16', 8.99, 1, 1, 0),
(3, 'Mad Max: Fury Road', 'Dans un monde post-apocalyptique où l eau et les ressources sont rares, Max tente de survivre dans un désert dominé par la violence. Il rencontre Furiosa, une guerrière qui cherche à libérer plusieurs femmes retenues prisonnières par un tyran. Ensemble, ils entreprennent une fuite dangereuse à travers le désert, poursuivis par une armée impitoyable.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBfgIOFZhqV0F6DyVNtkXiUWbQHqjNM1hssHlhN7NF2Q&s=10', '2015-05-15', 7.99, 2, 1, 0),
(4, 'John Wick', 'John Wick est un ancien tueur à gages qui mène désormais une vie tranquille après avoir quitté son passé criminel. Mais un événement tragique le pousse à reprendre les armes et à retrouver les hommes responsables. Son retour dans le monde dangereux des assassins déclenche une série de confrontations spectaculaires.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgB9Nb-zQb_uY77c4fs2hTBeERiO-oEAa4B4qNYuwsuQ&s=10', '2014-10-24', 6.99, 3, 1, 0),
(5, 'Gladiator', 'Maximus est un général romain respecté qui devient la cible de l empereur Commode après la prise du pouvoir. Déchu de son rang et séparé de sa famille, il est réduit en esclavage puis devient gladiateur. Déterminé à retrouver sa liberté et à venger les siens, il gagne progressivement le respect du peuple romain.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQeB84RSF3_XHnfxM4r9BViUanOdRkVmFIDJgmcTaFH9w&s=10', '2000-05-05', 7.99, 4, 1, 0),
(6, 'The Avengers', 'Lorsque le dieu Loki menace la Terre, Nick Fury décide de réunir plusieurs super-héros aux capacités extraordinaires. Iron Man, Captain America, Thor, Hulk, Black Widow et Hawkeye doivent apprendre à travailler ensemble malgré leurs différences. Leur mission est de protéger l humanité face à une invasion qui menace la planète.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTWrgXa4jDB7AAYqZuNJ9EUu0IWi4YN5oaKUZldp86nAQ&s=10', '2012-05-04', 8.99, 5, 1, 0),
(7, 'Mission: Impossible - Fallout', 'Après l échec d une mission visant à récupérer du plutonium, Ethan Hunt et son équipe doivent empêcher une organisation terroriste de provoquer une catastrophe mondiale. Entre poursuites, trahisons et opérations dangereuses, ils sont contraints de prendre des décisions difficiles. Ethan doit accomplir sa mission tout en protégeant les personnes qui lui sont proches.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRuDMxU61tKQY8L_NW-UN6ViyVptO4Ha2oWL4idunhBWA&s=10', '2018-07-27', 9.99, 6, 1, 0),
(8, 'The Matrix', 'Thomas Anderson, programmeur informatique connu sous le pseudonyme Neo, découvre que le monde dans lequel il vit est une réalité artificielle appelée la Matrice. Guidé par Morpheus et Trinity, il apprend à comprendre la véritable nature de son existence. Il doit alors choisir de poursuivre sa vie habituelle ou de découvrir la vérité sur l humanité.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRG5MoD8ASCfzqmURFdsp6FJxAJ1Lc4MRkbXuGe-wVDeQ&s=10', '1999-03-31', 7.99, 7, 1, 0),
(9, 'Top Gun: Maverick', 'Après plusieurs années de service, le pilote Pete Maverick Mitchell est chargé de former un groupe de jeunes aviateurs d élite pour une mission particulièrement dangereuse. Parmi eux se trouve Bradley Rooster Bradshaw, le fils de son ancien ami. Maverick doit transmettre son expérience, affronter les souvenirs de son passé et préparer son équipe à relever un défi exceptionnel.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ6oRLBJdcGEuoAkkFQuP_aAhfMWTUmPd64e3NjKtZ8GQ&s=10', '2022-05-27', 8.99, 9, 1, 0),
(10, 'Black Panther', 'T Challa revient au Wakanda après la mort de son père pour devenir le nouveau roi de cette nation africaine technologiquement avancée. Mais un adversaire lié à son passé vient remettre en question son pouvoir et ses responsabilités. T Challa doit alors défendre son peuple et décider quel avenir il souhaite offrir au Wakanda.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTnZRsTKBK8EJkvCJa3Q9IllthFpTAgo5sXGiMM8gCW1g&s=10', '2018-02-16', 7.99, 10, 1, 0),
(11, 'The Shawshank Redemption', 'Andy Dufresne, un banquier condamné à la prison à perpétuité pour le meurtre de sa femme, arrive à la prison de Shawshank. Il y rencontre Red, un détenu avec lequel il développe une amitié profonde. Malgré la dureté de la vie carcérale, Andy conserve son espoir et sa dignité, tout en préparant un avenir auquel personne ne s attend.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS6sch9oxKCVFnGGErPSqUkiv80A5dDMD_C-0OuUXldhQ&s=10', '1994-09-23', 8.99, 11, 2, 0),
(12, 'Forrest Gump', 'Forrest Gump est un homme simple et généreux dont la vie traverse plusieurs événements marquants de l histoire américaine. Malgré ses difficultés, il avance avec optimisme et rencontre des personnalités importantes au fil de ses aventures. Son amour pour Jenny reste au cœur de son parcours extraordinaire.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT48FtTQ_1UCVLmDusgzHjXZXu7E1KC_iIuWRMIQWMQng&s=10', '1994-07-06', 7.99, 12, 2, 0),
(13, 'The Godfather', 'La famille Corleone est l une des organisations mafieuses les plus puissantes de New York. Don Vito Corleone dirige ses affaires selon ses propres règles, tandis que son fils Michael souhaite d abord rester éloigné de cet univers. Mais les conflits entre familles criminelles vont progressivement l entraîner dans un monde de pouvoir, de loyauté et de violence.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQZ6HTBVahyli0o4Ob3LNfwKUDH9-kB3EUIAa9zRzLfiw&s=10', '1972-03-24', 9.99, 13, 2, 0),
(14, 'The Green Mile', 'Paul Edgecomb travaille comme gardien dans le couloir de la mort d une prison américaine. Son quotidien change avec l arrivée de John Coffey, un détenu condamné pour un crime terrible qui possède un comportement doux et un mystérieux don. Au fil du temps, Paul découvre des événements qui remettent en question ses convictions sur la justice et l humanité.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_EyrjdzXiwLO-clRR-dA1KYj7LIYB4fXk1HCnzeS7XA&s=10', '1999-12-10', 8.99, 11, 2, 0),
(15, 'Titanic', 'En 1912, le Titanic entreprend son voyage inaugural à travers l Atlantique avec des passagers issus de différentes classes sociales. À bord, Jack Dawson, un jeune artiste sans fortune, rencontre Rose DeWitt Bukater, une jeune femme issue d une famille riche. Malgré leurs différences, une histoire d amour naît entre eux, alors que le navire se dirige vers une catastrophe historique.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxVClbTlL5jeyZh3TTQk4Xy4ncHVii-7gRAylrMnyluA&s=10', '1997-12-19', 7.99, 14, 2, 0),
(16, 'A Beautiful Mind', 'John Nash est un brillant mathématicien dont les travaux révolutionnent les sciences. Alors que sa carrière prend son envol, il doit faire face à des troubles psychologiques qui bouleversent sa vie personnelle et professionnelle. Avec le soutien de son épouse Alicia, il tente de distinguer la réalité de ses perceptions et de poursuivre son travail.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQ7QYFnpPx6-08bRVrXRqbVic-SyG9Nw1OgVRydI8hyw&s=10', '2001-12-21', 6.99, 15, 2, 0),
(17, 'The Pursuit of Happyness', 'Chris Gardner est un père qui traverse une période financière extrêmement difficile après avoir perdu son emploi et son logement. Malgré les obstacles, il refuse d abandonner son fils et accepte un stage non rémunéré dans une société de courtage. Grâce à sa détermination et à son travail, il tente de construire une vie meilleure pour sa famille.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTLTyBWSZ8wCpfF6D4HAGXryyYfSB1c8yP9eWrJJsbJHg&s=10', '2006-12-15', 7.99, 16, 2, 0),
(18, 'Whiplash', 'Andrew Neiman est un jeune batteur ambitieux qui rêve de devenir un grand musicien de jazz. Il intègre un conservatoire prestigieux où il rencontre Terence Fletcher, un professeur aussi talentueux qu exigeant, connu pour ses méthodes d enseignement brutales. La relation entre les deux hommes devient une confrontation intense autour du talent, de la discipline et de la recherche de la perfection.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT7u6LHjahd3eUxg5y3OmvlZnlpp-juak8lTefhnq2jSQ&s=10', '2014-10-10', 8.99, 17, 2, 0),
(19, 'Joker', 'Arthur Fleck est un homme solitaire qui rêve de faire rire les autres et de devenir humoriste à Gotham City. Rejeté par la société et confronté à de nombreuses difficultés personnelles, il voit progressivement sa situation se dégrader. Son parcours révèle les conséquences de l exclusion sociale et sa transformation en une figure inquiétante.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT6YkhxJ_M2osA0JsDsLS5uf0VlpLmINvAiUi59wRgwzg&s=10', '2019-10-04', 9.99, 18, 2, 0),
(20, 'The Social Network', 'Mark Zuckerberg est un étudiant de Harvard passionné par l informatique qui développe un réseau social destiné à connecter les étudiants de son université. Son projet devient rapidement un phénomène mondial et donne naissance à Facebook. Mais le succès entraîne des conflits avec ses anciens amis et partenaires, qui contestent son rôle dans la création de l entreprise.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSwMx95nl2lJVNPuakpscK3PSi-FwoBXlGd6RXSsq3UmQ&s=10', '2010-10-01', 7.99, 19, 2, 0),
(21, 'Toy Story', 'Andy possède une collection de jouets qui prennent vie dès qu aucun humain ne les regarde. Woody, son jouet préféré, voit son quotidien bouleversé par l arrivée de Buzz l Éclair, un nouveau jouet spatial très populaire. D abord rivaux, les deux personnages se retrouvent loin de la maison et doivent apprendre à coopérer pour retrouver Andy.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcShT6fQWuEnPIs8fPsYqwQxqFdqctlwYimrrvIdoEJysQ&s=10', '1995-11-22', 5.99, 20, 3, 1),
(22, 'Finding Nemo', 'Marin, un poisson clown très protecteur, voit son fils Nemo capturé par un plongeur et emmené loin de leur récif. Déterminé à le retrouver, il traverse l océan et rencontre Dory, un poisson sympathique qui souffre de pertes de mémoire. Ensemble, ils affrontent de nombreux dangers et découvrent la force du courage et de l amour familial.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRtBGLkni4LlS2T0AgyP8zBjBrW6l4iGRmBqp5ygrc2NA&s', '2003-05-30', 5.99, 21, 5, 1),
(23, 'The Lion King', 'Simba est un jeune lion destiné à devenir le roi de la Terre des Lions après son père Mufasa. Mais une tragédie provoquée par son oncle Scar l oblige à quitter son royaume et à grandir loin de sa famille. Avec l aide de nouveaux amis, il devra retrouver son courage et accepter son destin pour sauver son peuple.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRzQQ1_w_Bqtucn8yJHiif70KjvWuwV1fIbmbYsbGIFAw&s=10', '1994-06-24', 6.99, 22, 4, 1),
(24, 'Frozen', 'Dans le royaume d Arendelle, Elsa possède un pouvoir magique qui lui permet de contrôler la glace et la neige. Lorsqu elle perd le contrôle de ses pouvoirs, le royaume est plongé dans un hiver éternel. Sa sœur Anna part alors à sa recherche, accompagnée de Kristoff, Sven et Olaf, pour tenter de sauver leur royaume.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRElUlYvft2ClC5beYxWXenGVm-FboRSQ3-CB5AiDGEDg&s=10', '2013-11-27', 6.99, 23, 3, 1),
(25, 'Shrek', 'Shrek est un ogre qui apprécie sa tranquillité dans son marais jusqu au jour où de nombreux personnages de contes de fées envahissent son territoire. Pour retrouver son calme, il accepte de partir en mission avec un âne très bavard afin de sauver la princesse Fiona. Leur aventure va bouleverser ses habitudes et lui faire découvrir l amitié et l amour.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSG-KvewsRKlhvekBbGIjawVEHGUtjsYyARZdUMAC-vCQ&s=10', '2001-05-18', 5.99, 24, 4, 1),
(26, 'Coco', 'Miguel est un jeune garçon passionné de musique qui rêve de devenir musicien malgré l interdiction de cette passion dans sa famille. Le jour de la fête des morts, il se retrouve mystérieusement transporté dans le monde des ancêtres. Accompagné de son nouvel ami Hector, il part à la découverte de son histoire familiale et de ses origines.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDhfs8IqkgnOJpD0rbCO4vBCPRzE6TXpjVCCrmHk_SVw&s=10', '2017-11-22', 6.99, 25, 3, 1),
(27, 'Monsters Inc.', 'Dans une ville peuplée de monstres, Bob et Sulli travaillent pour une entreprise qui produit de l énergie en récoltant les cris des enfants. Leur quotidien change lorsqu une petite fille humaine entre accidentellement dans leur monde. Les deux amis doivent alors la protéger tout en découvrant que les rires des enfants peuvent être plus puissants que leurs cris.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTA4EbBwQYEKmTZ73MpS-KOEvFB7qmemwLDOcK85fNtzw&s=10', '2001-11-02', 5.99, 26, 3, 1),
(28, 'Inside Out', 'Riley est une jeune fille dont les émotions vivent dans son esprit et influencent chacune de ses décisions. Joie, Tristesse, Colère, Peur et Dégoût travaillent ensemble pour l aider à comprendre le monde qui l entoure. Lorsque Riley déménage avec sa famille dans une nouvelle ville, ses émotions doivent apprendre à collaborer pour l accompagner dans ce grand changement.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTfvqhvFswBznxpFmFkITOhfW7hIl5LqhtZy4n3qJhpqg&s=10', '2015-06-19', 6.99, 26, 3, 1),
(29, 'Up', 'Carl Fredricksen est un vieil homme qui décide de réaliser le rêve qu il partageait autrefois avec sa femme Ellie : explorer les paysages d Amérique du Sud. Pour partir à l aventure, il attache des milliers de ballons à sa maison et s envole vers une destination lointaine. Mais il découvre bientôt que Russell, un jeune explorateur, se trouve également à bord. Ensemble, ils vivent une aventure pleine de rencontres et d émotions.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTF9bnyFKm6VtEkVH6h1P-a_asO4y19FhVQTo1WnihOPg&s=10', '2009-05-29', 5.99, 26, 5, 1),
(30, 'Ratatouille', 'Rémy est un rat doté d un odorat exceptionnel et d un véritable talent pour la cuisine. Malgré les préjugés liés à son espèce, il rêve de devenir un grand chef à Paris. Sa rencontre avec Linguini, un jeune employé maladroit d un restaurant réputé, lui donne l occasion de réaliser son rêve et de prouver que le talent peut venir de partout.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTE-5d8tlwcldYKxkWBjd2uJw7nH98bSE4an5ZxDWQs5Q&s=10', '2007-06-29', 5.99, 27, 4, 1),
(31, 'Zootopia', 'Judy Hopps est une jeune lapine qui réalise son rêve en devenant policière dans la grande ville de Zootopie. Pour faire ses preuves, elle accepte une enquête mystérieuse et doit collaborer avec Nick Wilde, un renard rusé. Ensemble, ils découvrent une affaire qui menace l harmonie entre les différentes espèces de la ville.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSa2E3n-dg9w2-hhLECxvcKfbWDZPDnvi4CMaNUa7KfEA&s=10', '2016-03-04', 6.99, 29, 5, 1),
(32, 'Moana', 'Moana est une jeune fille courageuse choisie par l océan pour sauver son île d une mystérieuse menace. Malgré les inquiétudes de sa famille, elle quitte son village et prend la mer à la recherche du demi-dieu Maui. Ensemble, ils affrontent des créatures extraordinaires et découvrent l importance du courage, de la liberté et des traditions.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR367sEYJnlrsS9cuySyDOkS_2inNLbf6EV2rmYd90NFA&s=10', '2016-11-23', 6.99, 30, 5, 1),
(36, 'The Odyssey', 'Ulysse, roi d’Ithaque, tente de retrouver son royaume après la guerre de Troie. Son long voyage à travers les mers devient une aventure dangereuse, remplie de créatures mythologiques, de dieux puissants et d’épreuves inattendues. Pendant son absence, sa famille attend son retour et doit faire face à de nouvelles menaces.', 'https://images.contentstack.io/v3/assets/blt13adb7e2033fcee5/bltdeb127bc976d0210/6acd0eb4e271b4776a0067d5/TheOdyssey_keyart_digital_poster_2000x3000.jpg?width=2560', '2026-07-17', 9.99, 1, 5, 0),
(37, 'Toy Story 5', 'Woody, Buzz l’Éclair et leurs amis découvrent un monde où les jouets doivent faire face à une nouvelle réalité : les enfants sont de plus en plus attirés par les technologies modernes. Entre humour, amitié et aventures inattendues, ils cherchent à comprendre leur place dans la vie de leur jeune propriétaire et à rester unis malgré les changements.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTkYzzotiT8aVwdCNtkzkW7iBtgGiU_ADonjZm7VzT1zw&s', '2026-06-19', 7.99, 21, 3, 1),
(38, 'Spider-Man: Brand New Day', 'Peter Parker poursuit sa vie de super-héros dans une nouvelle étape de son existence. Entre les responsabilités de Spider-Man, les dangers qui menacent New York et les difficultés de sa vie personnelle, il doit trouver le courage de protéger les habitants de la ville. Cette nouvelle aventure met à l’épreuve ses capacités, ses valeurs et sa détermination.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNpdTCY7IZN5-3eVyF_OoIRVEJa7nV6phXtdJoiT5akQ&s', '2026-07-31', 9.99, 32, 1, 0),
(39, 'The Super Mario Galaxy Movie', 'Mario et ses amis quittent leur univers habituel pour explorer de nouvelles galaxies extraordinaires. Au cours de leur voyage spatial, ils découvrent des planètes mystérieuses, rencontrent de nouveaux personnages et affrontent des ennemis redoutables. Avec l’aide de ses compagnons, Mario devra faire preuve de courage et d’ingéniosité pour surmonter les obstacles.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT9tw7NSI2swmgsdkSJR5mtI4RR4BDXTqxbY3-R-x9CIA&s=10', '2026-04-03', 7.99, 33, 3, 1),
(40, 'Michael', 'Ce film biographique retrace le parcours exceptionnel de Michael Jackson, depuis ses débuts dans la musique jusqu’à son ascension au rang de superstar mondiale. Il présente les moments importants de sa carrière, ses performances légendaires, ses relations personnelles et les défis auxquels il a été confronté. Une plongée dans la vie d’un artiste qui a profondément marqué l’histoire de la musique.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR7trkoBnY8Zx_HzbvrJQYznSxobb658X-nndOAEoU9iQ&s=10', '2026-04-24', 8.99, 34, 2, 0),
(41, 'Project Hail Mary', 'Ryland Grace se réveille seul à bord d’un vaisseau spatial, à des années-lumière de la Terre, sans se souvenir immédiatement de sa mission. Il découvre progressivement qu’il représente le dernier espoir de l’humanité face à une menace qui pourrait provoquer l’extinction de la vie sur notre planète. Grâce à ses connaissances scientifiques et à des rencontres inattendues, il tente de trouver une solution pour sauver le monde.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS34CltVd8Gr21BGM5yXb3BGaPe566GvqeEDE-tR7qzQQ&s=10', '2026-03-20', 9.99, 35, 5, 0),
(42, 'The Devil Wears Prada 2', 'Plusieurs années après ses débuts dans le monde exigeant de la mode, Andy Sachs retrouve Miranda Priestly et l’univers du magazine Runway. Alors que le secteur de la presse traverse de profonds changements, les anciennes relations professionnelles prennent une nouvelle dimension. Entre ambition, rivalités et décisions difficiles, les personnages doivent s’adapter à un monde de la mode en pleine évolution.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ0YJ8F1ZxZzkVTo-7Xj-nZ7J85mfVVjQa_xyAo5tuJPw&s=10', '2026-05-01', 8.99, 39, 2, 0);

-- --------------------------------------------------------

--
-- Structure de la table `movie_actors`
--

CREATE TABLE `movie_actors` (
  `movie_id` int(11) NOT NULL,
  `actor_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `movie_actors`
--

INSERT INTO `movie_actors` (`movie_id`, `actor_id`) VALUES
(1, 1),
(1, 2),
(2, 3),
(2, 4),
(3, 4),
(3, 5),
(4, 6),
(4, 7),
(5, 8),
(5, 9),
(6, 10),
(6, 11),
(7, 12),
(7, 13),
(8, 6),
(8, 14),
(9, 12),
(9, 15),
(10, 16),
(10, 17),
(11, 18),
(11, 19),
(12, 20),
(12, 21),
(13, 22),
(13, 23),
(14, 20),
(14, 24),
(15, 3),
(15, 25),
(16, 8),
(16, 26),
(17, 27),
(17, 28),
(18, 15),
(18, 29),
(19, 9),
(19, 30),
(20, 31),
(20, 32),
(21, 20),
(21, 33),
(22, 34),
(22, 35),
(23, 36),
(23, 37),
(24, 38),
(24, 39),
(25, 40),
(25, 41),
(26, 42),
(26, 43),
(27, 44),
(27, 45),
(28, 46),
(28, 47),
(29, 48),
(29, 49),
(30, 50),
(30, 51),
(31, 52),
(31, 53),
(32, 54),
(32, 55),
(36, 64),
(37, 20),
(38, 65),
(39, 66),
(40, 67),
(41, 68),
(42, 69);

-- --------------------------------------------------------

--
-- Structure de la table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `order_date` datetime DEFAULT current_timestamp(),
  `status` varchar(30) DEFAULT 'completed'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `total_amount`, `order_date`, `status`) VALUES
(1, 1, 34.96, '2026-11-15 20:45:23', 'completed'),
(2, 1, 7.99, '2026-11-15 20:58:19', 'completed'),
(3, 5, 7.99, '2026-11-15 21:10:52', 'completed'),
(4, 1, 7.99, '2026-11-16 14:31:27', 'completed'),
(5, 1, 18.97, '2026-11-17 19:30:10', 'completed'),
(6, 1, 52.94, '2026-11-19 16:39:52', 'completed'),
(7, 1, 9.99, '2026-11-19 20:27:34', 'completed'),
(8, 1, 7.99, '2026-11-19 20:47:54', 'completed'),
(9, 1, 7.99, '2026-11-19 20:50:44', 'completed'),
(10, 1, 6.99, '2026-11-20 11:57:07', 'completed'),
(11, 1, 9.99, '2026-11-20 12:00:49', 'completed'),
(12, 1, 14.98, '2026-11-21 21:30:07', 'completed');

-- --------------------------------------------------------

--
-- Structure de la table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `movie_id` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `movie_id`, `price`) VALUES
(1, 1, 37, 7.99),
(2, 1, 39, 7.99),
(3, 1, 40, 8.99),
(4, 1, 41, 9.99),
(5, 2, 37, 7.99),
(6, 3, 37, 7.99),
(7, 4, 39, 7.99),
(8, 5, 4, 6.99),
(9, 5, 22, 5.99),
(10, 5, 27, 5.99),
(11, 6, 4, 6.99),
(12, 6, 13, 9.99),
(13, 6, 36, 9.99),
(14, 6, 37, 7.99),
(15, 6, 40, 8.99),
(16, 6, 42, 8.99),
(17, 7, 38, 9.99),
(18, 8, 10, 7.99),
(19, 9, 17, 7.99),
(20, 10, 16, 6.99),
(21, 11, 19, 9.99),
(22, 12, 18, 8.99),
(23, 12, 29, 5.99);

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `created_at`) VALUES
(1, 'test', 'test@gamil.com', '$2y$12$TlB6p.LjEDSYL4angefhXeP3FwAaHwHQSYMOyexx69BFaNfGTi1We', '2026-11-14 18:35:16'),
(2, 'nouha', 'nouha@gmail.com', '$2y$12$qetSOhFmEqBKKytY69r/aOeMZGirkNcoPlSx.rGFe2TQObizjTZWy', '2026-11-15 18:02:18'),
(5, 'anis', 'anis@gmail.com', '$2y$12$hS7AXs9zN30VQTrxOGfHceYSukcrhGvmbxCwRxrGRzF4DTRhlhKgW', '2026-11-15 21:10:12'),
(6, 'test2', 'test2@gmail.com', '$2y$12$xd.GOZD7DF3uATINixMFguebuBie4SxJFDnGcwmsDaxgAPr56YpTW', '2026-11-15 21:13:43'),
(7, 'test3', 'test3@gmail.com', '$2y$12$Np9eWZdgFhJr2joEVFbEE.70Cew5w.EhxYoYM1BSVXDZmsIXtjD12', '2026-11-15 21:15:15');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `actors`
--
ALTER TABLE `actors`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`movie_id`),
  ADD KEY `movie_id` (`movie_id`);

--
-- Index pour la table `directors`
--
ALTER TABLE `directors`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `genres`
--
ALTER TABLE `genres`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Index pour la table `movies`
--
ALTER TABLE `movies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_movie_director` (`director_id`),
  ADD KEY `fk_movie_genre` (`genre_id`);

--
-- Index pour la table `movie_actors`
--
ALTER TABLE `movie_actors`
  ADD PRIMARY KEY (`movie_id`,`actor_id`),
  ADD KEY `actor_id` (`actor_id`);

--
-- Index pour la table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Index pour la table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_id` (`order_id`,`movie_id`),
  ADD KEY `movie_id` (`movie_id`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `actors`
--
ALTER TABLE `actors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT pour la table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT pour la table `directors`
--
ALTER TABLE `directors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT pour la table `genres`
--
ALTER TABLE `genres`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `movies`
--
ALTER TABLE `movies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT pour la table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT pour la table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`);

--
-- Contraintes pour la table `movies`
--
ALTER TABLE `movies`
  ADD CONSTRAINT `fk_movie_director` FOREIGN KEY (`director_id`) REFERENCES `directors` (`id`),
  ADD CONSTRAINT `fk_movie_genre` FOREIGN KEY (`genre_id`) REFERENCES `genres` (`id`);

--
-- Contraintes pour la table `movie_actors`
--
ALTER TABLE `movie_actors`
  ADD CONSTRAINT `movie_actors_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`),
  ADD CONSTRAINT `movie_actors_ibfk_2` FOREIGN KEY (`actor_id`) REFERENCES `actors` (`id`);

--
-- Contraintes pour la table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
