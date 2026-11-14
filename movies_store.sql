
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


CREATE TABLE `actors` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


INSERT INTO `actors` (`id`, `name`) VALUES
(1, 'Christian Bale'),
(2, 'Heath Ledger'),
(3, 'Leonardo DiCaprio'),
(4, 'Tom Hardy'),
(5, 'Charlize Theron'),
(6, 'Keanu Reeves'),
(7, 'Michael Nyqvist'),
(8, 'Russell Crowe'),
(9, 'Joaquin Phoenix'),
(10, 'Robert Downey Jr.'),
(11, 'Chris Evans'),
(12, 'Tom Cruise'),
(13, 'Henry Cavill'),
(14, 'Laurence Fishburne'),
(15, 'Miles Teller'),
(16, 'Chadwick Boseman'),
(17, 'Michael B. Jordan'),
(18, 'Tim Robbins'),
(19, 'Morgan Freeman'),
(20, 'Tom Hanks'),
(21, 'Robin Wright'),
(22, 'Marlon Brando'),
(23, 'Al Pacino'),
(24, 'Michael Clarke Duncan'),
(25, 'Kate Winslet'),
(26, 'Jennifer Connelly'),
(27, 'Will Smith'),
(28, 'Jaden Smith'),
(29, 'J.K. Simmons'),
(30, 'Robert De Niro'),
(31, 'Jesse Eisenberg'),
(32, 'Andrew Garfield');



CREATE TABLE `cart_items` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `movie_id` int(11) NOT NULL,
  `added_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;



CREATE TABLE `directors` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


INSERT INTO `directors` (`id`, `name`) VALUES
(1, 'Christopher Nolan'),
(2, 'George Miller'),
(3, 'Chad Stahelski'),
(4, 'Ridley Scott'),
(5, 'Joss Whedon'),
(6, 'Christopher McQuarrie'),
(7, 'Lana Wachowski'),
(8, 'Lilly Wachowski'),
(9, 'Joseph Kosinski'),
(10, 'Ryan Coogler'),
(11, 'Frank Darabont'),
(12, 'Robert Zemeckis'),
(13, 'Francis Ford Coppola'),
(14, 'James Cameron'),
(15, 'Ron Howard'),
(16, 'Gabriele Muccino'),
(17, 'Damien Chazelle'),
(18, 'Todd Phillips'),
(19, 'David Fincher'),
(20, 'John Lasseter'),
(21, 'Andrew Stanton'),
(22, 'Roger Allers'),
(23, 'Chris Buck'),
(24, 'Vicky Jenson'),
(25, 'Lee Unkrich'),
(26, 'Pete Docter'),
(27, 'Brad Bird'),
(28, 'Bob Peterson'),
(29, 'Rich Moore'),
(30, 'Ron Clements'),
(31, 'Pete Docter'),
(32, 'Destin Daniel Cretton'),
(33, 'Aaron Horvath'),
(34, 'Antoine Fuqua'),
(35, 'Phil Lord et Christopher Miller'),
(36, 'Takashi Yamazaki'),
(39, 'David Frankel');


CREATE TABLE `genres` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;



INSERT INTO `genres` (`id`, `name`) VALUES
(1, 'Action'),
(3, 'Animation'),
(5, 'Aventure'),
(2, 'Drama'),
(4, 'Famille');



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



CREATE TABLE `movie_actors` (
  `movie_id` int(11) NOT NULL,
  `actor_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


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
(20, 32);



CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `order_date` datetime DEFAULT current_timestamp(),
  `status` varchar(30) DEFAULT 'completed'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;



CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `movie_id` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


ALTER TABLE `actors`
  ADD PRIMARY KEY (`id`);


ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`movie_id`),
  ADD KEY `movie_id` (`movie_id`);

ALTER TABLE `directors`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `genres`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

ALTER TABLE `movies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_movie_director` (`director_id`),
  ADD KEY `fk_movie_genre` (`genre_id`);


ALTER TABLE `movie_actors`
  ADD PRIMARY KEY (`movie_id`,`actor_id`),
  ADD KEY `actor_id` (`actor_id`);

ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);


ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_id` (`order_id`,`movie_id`),
  ADD KEY `movie_id` (`movie_id`);


ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);


ALTER TABLE `actors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;


ALTER TABLE `cart_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;


ALTER TABLE `directors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

ALTER TABLE `genres`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;


ALTER TABLE `movies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;


ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;


ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;


ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`);


ALTER TABLE `movies`
  ADD CONSTRAINT `fk_movie_director` FOREIGN KEY (`director_id`) REFERENCES `directors` (`id`),
  ADD CONSTRAINT `fk_movie_genre` FOREIGN KEY (`genre_id`) REFERENCES `genres` (`id`);


ALTER TABLE `movie_actors`
  ADD CONSTRAINT `movie_actors_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`),
  ADD CONSTRAINT `movie_actors_ibfk_2` FOREIGN KEY (`actor_id`) REFERENCES `actors` (`id`);


ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);


ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`);
COMMIT;

