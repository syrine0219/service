-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : jeu. 30 oct. 2025 à 23:17
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `service`
--

-- --------------------------------------------------------

--
-- Structure de la table `decision`
--

CREATE TABLE `decision` (
  `id` int(11) NOT NULL,
  `approved` bit(1) NOT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `date` datetime(6) DEFAULT NULL,
  `decision_by_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `decision`
--

INSERT INTO `decision` (`id`, `approved`, `comment`, `date`, `decision_by_id`) VALUES
(1, b'1', 'Conforme aux règles', '2025-07-01 00:00:00.000000', 1),
(2, b'0', 'Manque de justificatifs', '2025-07-02 00:00:00.000000', 1),
(3, b'1', 'Validation finale', '2025-07-04 00:00:00.000000', 3),
(4, b'0', 'Trop de congés simultanés', '2025-07-04 00:00:00.000000', 3),
(5, b'1', 'Approuvé par RH', '2025-07-03 00:00:00.000000', 2),
(6, b'0', 'Effectif trop réduit cette période', '2025-07-04 00:00:00.000000', 2),
(7, b'1', 'daccord', '2025-07-04 22:04:35.000000', 2),
(8, b'1', 'nothing', '2025-07-04 22:12:59.000000', 1),
(9, b'0', 'pas de raison', '2025-07-05 13:53:47.000000', 3),
(10, b'1', 'pa sde commantaire', '2025-07-06 00:23:24.000000', 3),
(11, b'0', '', '2025-07-08 18:36:51.000000', 2),
(12, b'1', NULL, NULL, NULL),
(13, b'1', '', NULL, NULL),
(14, b'1', NULL, NULL, NULL),
(15, b'1', '', NULL, NULL),
(16, b'1', '', NULL, NULL),
(17, b'0', 'we need worker right now , sorry', '2025-08-11 13:05:23.000000', 3),
(21, b'1', 'sssss', '2025-08-11 14:05:53.000000', 3),
(22, b'1', '', NULL, NULL),
(23, b'1', 'd\'accord', '2025-08-11 14:16:45.000000', 3),
(24, b'0', '', NULL, NULL),
(25, b'0', '', NULL, NULL),
(26, b'1', '', NULL, NULL),
(27, b'1', NULL, NULL, NULL),
(28, b'1', 'tesssss', NULL, NULL),
(29, b'0', '', NULL, NULL),
(30, b'1', '', NULL, NULL),
(31, b'1', '', NULL, NULL),
(32, b'1', '', '2025-08-19 23:45:17.000000', 3),
(33, b'1', 'all good', '2025-08-20 20:15:21.000000', 3),
(34, b'0', '', NULL, NULL),
(35, b'0', '', '2025-08-20 20:34:33.000000', 3),
(36, b'1', 'teeeeest', NULL, NULL),
(37, b'1', 'teeeeest', '2025-08-20 21:11:49.000000', 3),
(38, b'1', NULL, NULL, NULL),
(39, b'1', 'jawek behi', NULL, NULL),
(40, b'1', 'jawek behi', '2025-08-26 21:33:09.000000', 3);

-- --------------------------------------------------------

--
-- Structure de la table `demande_avance`
--

CREATE TABLE `demande_avance` (
  `id` bigint(20) NOT NULL,
  `admin_comment` varchar(255) DEFAULT NULL,
  `admin_response_amount` double NOT NULL,
  `date_request` date NOT NULL,
  `requested_amount` double NOT NULL,
  `status` enum('ACCEPTE','EN_ATTENTE_ADMIN','EN_ATTENTE_RH','REFUSE_ADMIN','REFUSE_RH') NOT NULL,
  `worker_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `demande_avance`
--

INSERT INTO `demande_avance` (`id`, `admin_comment`, `admin_response_amount`, `date_request`, `requested_amount`, `status`, `worker_id`) VALUES
(1, 'test', 200, '2025-08-05', 500, 'ACCEPTE', 1),
(2, 'c\'est tout', 600, '2025-08-07', 800, 'ACCEPTE', 3),
(3, 'Accordé montant partiel', 300, '2025-08-02', 500, 'ACCEPTE', 4),
(4, 'Accordé intégralement', 700, '2025-08-01', 700, 'ACCEPTE', 6),
(5, 'Budget insuffisant', 0, '2025-07-28', 400, 'REFUSE_ADMIN', 5),
(6, 'Dossier incomplet', 0, '2025-07-30', 600, 'REFUSE_ADMIN', 9),
(7, 'nothing', 0, '2025-08-11', 100, 'REFUSE_ADMIN', 9),
(8, 'hhh', 150, '2025-08-11', 100, 'ACCEPTE', 9),
(9, '', 43, '2025-08-11', 234, 'ACCEPTE', 6);

-- --------------------------------------------------------

--
-- Structure de la table `demande_conge`
--

CREATE TABLE `demande_conge` (
  `id` bigint(20) NOT NULL,
  `attachment_path` varchar(255) DEFAULT NULL,
  `date_demande` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `status` enum('ACCEPTE','EN_ATTENTE_ADMIN','EN_ATTENTE_RH','REFUSE_ADMIN','REFUSE_RH') DEFAULT NULL,
  `type` enum('ANNUEL','AUTRE','MALADIE','MATERNITE','SANS_SOLDE') DEFAULT NULL,
  `admin_decision_id` int(11) DEFAULT NULL,
  `rh_decision_id` int(11) DEFAULT NULL,
  `secretaire_decision_id` int(11) DEFAULT NULL,
  `worker_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `demande_conge`
--

INSERT INTO `demande_conge` (`id`, `attachment_path`, `date_demande`, `end_date`, `reason`, `start_date`, `status`, `type`, `admin_decision_id`, `rh_decision_id`, `secretaire_decision_id`, `worker_id`) VALUES
(1, NULL, '2025-07-14', '2025-07-14', 'Vacances annuelles', '2025-07-10', 'ACCEPTE', 'AUTRE', 5, 3, 1, 1),
(2, NULL, '2025-07-06', '2025-07-25', 'Voyage familial', '2025-07-20', 'REFUSE_ADMIN', 'MALADIE', NULL, NULL, 2, 2),
(3, NULL, '2025-07-27', '2025-08-07', 'Repos médical', '2025-08-01', 'REFUSE_ADMIN', 'ANNUEL', NULL, NULL, 1, 3),
(4, NULL, '2025-07-01', '2025-07-22', 'Participation à une conférence', '2025-07-18', 'ACCEPTE', 'SANS_SOLDE', NULL, 3, 1, 4),
(5, NULL, '2025-07-29', '2025-07-09', 'Evénement personnel', '2025-07-05', 'REFUSE_RH', 'MATERNITE', 6, 4, 2, 5),
(6, NULL, '2025-04-13', '2025-07-24', 'une vacance', '2025-07-15', 'ACCEPTE', 'MALADIE', NULL, NULL, NULL, 1),
(7, NULL, '2025-05-05', '2025-07-26', 'vide', '2025-07-23', 'REFUSE_RH', 'SANS_SOLDE', NULL, NULL, NULL, 1),
(8, NULL, '2025-07-06', '2025-07-26', 'fgdxfg', '2025-07-19', 'REFUSE_RH', 'MATERNITE', NULL, NULL, NULL, 1),
(9, NULL, '2024-12-20', '2025-01-15', 'Vacances d\'hiver', '2025-01-10', 'ACCEPTE', 'SANS_SOLDE', NULL, NULL, NULL, 1),
(10, NULL, '2025-02-15', '2025-03-07', 'Vacances de printemps', '2025-03-01', 'ACCEPTE', 'SANS_SOLDE', NULL, NULL, NULL, 1),
(11, NULL, '2024-06-10', '2024-07-30', 'Vacances d\'été', '2024-07-20', 'ACCEPTE', 'MALADIE', NULL, NULL, NULL, 1),
(12, NULL, '2025-01-20', '2025-02-10', 'Formation professionnelle', '2025-02-05', 'ACCEPTE', 'MALADIE', NULL, NULL, NULL, 2),
(13, NULL, '2024-11-15', '2024-12-31', 'Vacances de fin d\'année', '2024-12-20', 'ACCEPTE', 'SANS_SOLDE', NULL, NULL, NULL, 2),
(14, NULL, '2024-07-01', '2024-09-10', 'Pèlerinage', '2024-09-01', 'ACCEPTE', 'MALADIE', NULL, NULL, NULL, 3),
(15, NULL, '2025-04-10', '2025-04-22', 'Repos médical', '2025-04-15', 'ACCEPTE', 'SANS_SOLDE', NULL, NULL, NULL, 3),
(16, NULL, '2024-06-30', '2024-08-15', 'Vacances familiales', '2024-08-01', 'ACCEPTE', 'MALADIE', NULL, NULL, NULL, 4),
(17, NULL, '2024-12-20', '2025-01-07', 'Consultation médicale', '2025-01-05', 'ACCEPTE', 'SANS_SOLDE', NULL, NULL, NULL, 4),
(18, NULL, '2024-10-01', '2024-11-17', 'Mariage', '2024-11-10', 'ACCEPTE', 'MALADIE', NULL, NULL, NULL, 5),
(19, NULL, '2025-03-15', '2025-05-10', 'Vacances', '2025-05-01', 'ACCEPTE', 'SANS_SOLDE', NULL, NULL, NULL, 5),
(20, 'attachment_1751995958044.pdf', '2025-07-08', '2025-07-27', 'vacances', '2025-07-23', 'REFUSE_ADMIN', 'MATERNITE', NULL, NULL, NULL, 6),
(24, 'attachment_1754676843885.pdf', '2025-08-08', '2025-08-28', 'zzzzzz', '2025-08-21', 'REFUSE_ADMIN', 'MATERNITE', NULL, NULL, NULL, 9),
(25, NULL, '2025-08-09', '2025-08-20', 'ghdhdhd', '2025-08-11', 'ACCEPTE', 'MATERNITE', NULL, NULL, NULL, 6),
(26, NULL, '2025-08-20', '2025-08-27', 'bbbbbb', '2025-08-23', 'ACCEPTE', 'MATERNITE', NULL, NULL, NULL, 6);

-- --------------------------------------------------------

--
-- Structure de la table `mission_requests`
--

CREATE TABLE `mission_requests` (
  `id` bigint(20) NOT NULL,
  `date_request` date NOT NULL,
  `destination` varchar(255) NOT NULL,
  `end_date` date NOT NULL,
  `mission_date` date NOT NULL,
  `status` enum('ACCEPTE','EN_ATTENTE_ADMIN','EN_ATTENTE_RH','REFUSE_ADMIN','REFUSE_RH') DEFAULT NULL,
  `admin_decision_id` int(11) DEFAULT NULL,
  `rh_decision_id` int(11) DEFAULT NULL,
  `secretaire_decision_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `mission_requests`
--

INSERT INTO `mission_requests` (`id`, `date_request`, `destination`, `end_date`, `mission_date`, `status`, `admin_decision_id`, `rh_decision_id`, `secretaire_decision_id`) VALUES
(1, '2025-08-01', 'Paris, France', '2025-08-10', '2025-08-05', 'ACCEPTE', 28, NULL, NULL),
(2, '2025-08-03', 'Madrid, Spain', '2025-08-15', '2025-08-08', 'REFUSE_ADMIN', 29, NULL, NULL),
(3, '2025-08-05', 'Berlin, Germany', '2025-08-20', '2025-08-12', 'ACCEPTE', 30, NULL, NULL),
(4, '2025-08-07', 'Rome, Italy', '2025-08-18', '2025-08-09', 'ACCEPTE', 31, NULL, NULL),
(5, '2025-08-10', 'Dubai, UAE', '2025-08-25', '2025-08-15', 'REFUSE_ADMIN', 34, NULL, NULL),
(6, '2025-08-20', 'Bali', '2025-08-24', '2025-08-20', 'ACCEPTE', 36, NULL, 27),
(7, '2025-08-26', 'sfax', '2025-08-29', '2025-08-27', 'ACCEPTE', 39, NULL, 38);

-- --------------------------------------------------------

--
-- Structure de la table `mission_request_workers`
--

CREATE TABLE `mission_request_workers` (
  `mission_request_id` bigint(20) NOT NULL,
  `worker_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `mission_request_workers`
--

INSERT INTO `mission_request_workers` (`mission_request_id`, `worker_id`) VALUES
(1, 1),
(1, 6),
(2, 2),
(2, 3),
(2, 4),
(3, 5),
(4, 1),
(4, 3),
(4, 4),
(5, 6),
(5, 9),
(6, 6),
(6, 9),
(7, 6),
(7, 9);

-- --------------------------------------------------------

--
-- Structure de la table `notification`
--

CREATE TABLE `notification` (
  `id` int(11) NOT NULL,
  `message` varchar(255) DEFAULT NULL,
  `is_read` bit(1) DEFAULT NULL,
  `timestamp` datetime(6) DEFAULT NULL,
  `recipient_id` bigint(20) DEFAULT NULL,
  `read` bit(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `notification`
--

INSERT INTO `notification` (`id`, `message`, `is_read`, `timestamp`, `recipient_id`, `read`) VALUES
(7, '✅ La demande de congé du 10 au 14 juillet de \"Ahmed Ben Salah\" a été approuvée.', b'1', '2025-07-04 08:00:00.000000', 1, b'1'),
(8, '❌ La demande de congé de \"Meriem Trabelsi\" a été refusée par le secrétaire.', b'1', '2025-07-02 09:30:00.000000', 2, b'1'),
(9, '✅ La demande de congé de \"Ali Gharbi\" a été validée par RH. En attente de la décision du Directeur.', b'1', '2025-07-03 11:15:00.000000', 3, b'1'),
(10, '✅ La demande de congé de \"Ali Gharbi\" a été approuvée par RH (Bob Martin).', b'1', '2025-07-04 22:04:35.000000', 3, b'1'),
(11, '✅ La demande de congé de \"Ahmed Ben Salah\" a été validée par SECRETAIRE (Alice Unknown).', b'1', '2025-07-04 22:12:59.000000', 1, b'1'),
(12, '✅ La demande de congé de \"Ahmed Ben Salah\" a été validée par RH (Bob Martin). En attente de la décision du Directeur.', b'1', '2025-07-05 13:51:21.000000', 1, b'1'),
(13, '❌ La demande de congé de \"Ali Gharbi\" a été refusée par ADMIN (Charlie Durand).', b'1', '2025-07-05 13:53:47.000000', 3, b'1'),
(14, '🎉 La demande de congé de \"Ahmed Ben Salah\" a été définitivement acceptée.', b'1', '2025-07-06 00:23:24.000000', 1, b'1'),
(15, '❌ La demande de congé du 2025-07-19 au 2025-07-26 de Ahmed Ben Salah a été refusée par RH (Bob Martin)', b'1', '2025-07-08 18:36:51.000000', 1, b'1'),
(16, '✔ La demande de congé du 2025-07-23 au 2025-07-27 de Marwen Feki a été validée par RH (Bob Martin). En attente de validation du Directeur.', b'1', '2025-07-08 18:37:12.000000', 6, b'1'),
(17, 'Votre demande de congé du 11/08/2025 au 20/08/2025 a été approuvée.', NULL, '2025-08-11 14:05:53.000000', 6, b'1'),
(18, 'Votre demande d\'avance a été approuvée.', NULL, '2025-08-12 00:42:01.000000', 6, b'1'),
(19, 'La demande d\'ordre de mission a été approuvée.', NULL, '2025-08-14 19:08:20.000000', 9, b'1'),
(20, 'La demande de congé du Marwen Feki du 23/08/2025 au 27/08/2025 a été approuvée.', NULL, '2025-08-20 11:55:00.000000', 6, b'1'),
(21, 'La demande de congé du Marwen Feki du 23/08/2025 au 27/08/2025 a été approuvée.', NULL, '2025-08-20 20:15:21.000000', 6, b'1'),
(22, '✅ L\'ordre de mission pour Marwen Feki à sfax a été approuvé.', NULL, '2025-08-26 21:33:09.000000', 9, b'1'),
(23, '✅ L\'ordre de mission pour Marwen Feki à sfax a été approuvé.', NULL, '2025-08-26 21:33:09.000000', 6, b'1');

-- --------------------------------------------------------

--
-- Structure de la table `password_reset_token`
--

CREATE TABLE `password_reset_token` (
  `id` bigint(20) NOT NULL,
  `expiry_date` datetime(6) DEFAULT NULL,
  `token` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `password_reset_token_seq`
--

CREATE TABLE `password_reset_token_seq` (
  `next_val` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `password_reset_token_seq`
--

INSERT INTO `password_reset_token_seq` (`next_val`) VALUES
(1);

-- --------------------------------------------------------

--
-- Structure de la table `user`
--

CREATE TABLE `user` (
  `id` bigint(20) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `profile_image_path` varchar(255) DEFAULT NULL,
  `role` enum('ADMIN','RH','SECRETAIRE') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `user`
--

INSERT INTO `user` (`id`, `address`, `date_of_birth`, `email`, `gender`, `name`, `password`, `phone`, `profile_image_path`, `role`) VALUES
(1, '123 Rue de Paris', '1990-05-15', 'alice.dupont@example.com', 'F', 'Alice Dupont', '$2a$13$jz89t9nIMATSeuw0lKGQlea2ddswh3OLlluxKuqYygdpQGVKRnDC.', '123456789', NULL, 'SECRETAIRE'),
(2, '456 Avenue de Lyon', '1985-12-03', 'bob.martin@example.com', 'M', 'Bob Martin', '$2a$13$jz89t9nIMATSeuw0lKGQlea2ddswh3OLlluxKuqYygdpQGVKRnDC.', '987654321', NULL, 'RH'),
(3, '789 Boulevard Marseille', '1992-07-21', 'charlie.durand@example.com', 'M', 'Charlie Durand', '$2a$13$jz89t9nIMATSeuw0lKGQlea2ddswh3OLlluxKuqYygdpQGVKRnDC.', '555123456', NULL, 'ADMIN');

-- --------------------------------------------------------

--
-- Structure de la table `worker`
--

CREATE TABLE `worker` (
  `id` bigint(20) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `cin` varchar(255) DEFAULT NULL,
  `creation_date` date DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `department` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `position` varchar(255) DEFAULT NULL,
  `profile_image_path` varchar(255) DEFAULT NULL,
  `salary` float NOT NULL,
  `status` varchar(255) DEFAULT NULL,
  `total_conge_days` int(11) NOT NULL,
  `used_conge_days` int(11) NOT NULL,
  `related_files_path` varchar(255) DEFAULT NULL,
  `last_conge_credit_update` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `worker`
--

INSERT INTO `worker` (`id`, `address`, `cin`, `creation_date`, `date_of_birth`, `department`, `email`, `gender`, `name`, `phone`, `position`, `profile_image_path`, `salary`, `status`, `total_conge_days`, `used_conge_days`, `related_files_path`, `last_conge_credit_update`) VALUES
(1, 'Tunis, Tunisia', '08123456', '2025-07-03', '1995-03-12', 'IT', 'ahmed.bensalah@united.tn', 'Homme', 'Ahmed Ben Salah', '98981234', 'Développeur Java', 'profile_1751733035137.png', 2500, 'actif', 30, 5, NULL, NULL),
(2, 'Sfax, Tunisia', '09876543', '2025-07-03', '1992-07-08', 'RH', 'meriem.trabelsi@united.tn', 'Femme', 'Meriem Trabelsi', '98112233', 'Responsable RH', 'profile_1751733035134.png', 2700, 'actif', 30, 2, NULL, NULL),
(3, 'Sousse, Tunisia', '09112233', '2025-07-03', '1988-11-22', 'Finance', 'ali.gharbi@united.tn', 'Homme', 'Ali Gharbi', '95889977', 'Comptable', 'profile_1751733035131.png', 2400, 'inactif', 30, 0, NULL, NULL),
(4, 'Ariana, Tunisia', '08765432', '2025-07-03', '1993-04-30', 'Marketing', 'sana.khemiri@united.tn', 'Femme', 'Sana Khemiri', '92774455', 'Chef de projet', 'profile_1751733035135.png', 2600, 'actif', 30, 3, NULL, NULL),
(5, 'Bizerte, Tunisia', '09334455', '2025-07-03', '1990-01-18', 'Maintenance', 'youssef.chatti@united.tn', 'Homme', 'Youssef Chatti', '93445566', 'Technicien', 'profile_1751733035132.png', 2000, 'actif', 30, 6, NULL, NULL),
(6, 'Cité el ghazela', '11152480', '2025-07-05', '2001-02-26', 'IT', 'marwenfeki214@gmail.com', 'Homme', 'Marwen Feki', '52423987', 'Ingénieur', 'profile_1751733035138.jpg', 2000, 'actif', 25, 5, 'profile_1756204560018.pdf', NULL),
(7, 'zdqzqdqqdzqdz', '215151551', '2025-07-06', '2000-07-11', 'RH', 'qzdqzdqdzqdz@gmail.com', 'Homme', 'test', '5252255225', 'portier', 'profile_1751735515145.jpg', 2000, 'actif', 30, 0, NULL, NULL),
(9, 'NNNNNNNNN', '23232323', '2025-08-06', '1998-02-23', 'it', 'marwen.feki26@gmail.com', 'Homme', 'tettee', '52423987', 'ING', 'profile_1754475744506.jpg', 2000, 'actif', 30, 0, NULL, NULL),
(10, 'Sidi mansour klm 9.5', '65656565', '2025-08-14', '2007-11-15', 'it', 'marwen.feki26@gmail.com', 'Homme', 'test again', '52423987', 'ING', 'profile_1755208088890.jpg', 2000, 'actif', 30, 0, 'profile_1755208088890.pdf;profile_1755208088895.pdf', NULL);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `decision`
--
ALTER TABLE `decision`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKlqtdiisk5dw8n6cxy0l207jl6` (`decision_by_id`);

--
-- Index pour la table `demande_avance`
--
ALTER TABLE `demande_avance`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKskqbth1wf0b1ah047jpjpahr9` (`worker_id`);

--
-- Index pour la table `demande_conge`
--
ALTER TABLE `demande_conge`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKkcx32o5pn6bcqsedudr0loa3a` (`admin_decision_id`),
  ADD KEY `FKdyphjbupcn84kv11cfw9wv4n1` (`rh_decision_id`),
  ADD KEY `FK2vncm3owrnjpv1pjena0y5e1b` (`secretaire_decision_id`),
  ADD KEY `FKl70jtme1rajhimvwjps5k4nnx` (`worker_id`);

--
-- Index pour la table `mission_requests`
--
ALTER TABLE `mission_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKb548il48nb3blelmt4m8fgb7l` (`admin_decision_id`),
  ADD KEY `FKhe2pwpqsk2mwn2n09w6724tc7` (`rh_decision_id`),
  ADD KEY `FK6as9v558wx95up9pv41oyvbd` (`secretaire_decision_id`);

--
-- Index pour la table `mission_request_workers`
--
ALTER TABLE `mission_request_workers`
  ADD KEY `FKmepnk3416twu0olpfn5oo16we` (`worker_id`),
  ADD KEY `FKnaxlowe1olt44dv9otmw973ww` (`mission_request_id`);

--
-- Index pour la table `notification`
--
ALTER TABLE `notification`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK6ain8wypd4advoj0ft74p5l9a` (`recipient_id`);

--
-- Index pour la table `password_reset_token`
--
ALTER TABLE `password_reset_token`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKfo1xfvl7j5qqetduq61cqjym7` (`user_id`);

--
-- Index pour la table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `worker`
--
ALTER TABLE `worker`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `decision`
--
ALTER TABLE `decision`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT pour la table `demande_avance`
--
ALTER TABLE `demande_avance`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT pour la table `demande_conge`
--
ALTER TABLE `demande_conge`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT pour la table `mission_requests`
--
ALTER TABLE `mission_requests`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `notification`
--
ALTER TABLE `notification`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT pour la table `user`
--
ALTER TABLE `user`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `worker`
--
ALTER TABLE `worker`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `decision`
--
ALTER TABLE `decision`
  ADD CONSTRAINT `FKlqtdiisk5dw8n6cxy0l207jl6` FOREIGN KEY (`decision_by_id`) REFERENCES `user` (`id`);

--
-- Contraintes pour la table `demande_avance`
--
ALTER TABLE `demande_avance`
  ADD CONSTRAINT `FKskqbth1wf0b1ah047jpjpahr9` FOREIGN KEY (`worker_id`) REFERENCES `worker` (`id`);

--
-- Contraintes pour la table `demande_conge`
--
ALTER TABLE `demande_conge`
  ADD CONSTRAINT `FK2vncm3owrnjpv1pjena0y5e1b` FOREIGN KEY (`secretaire_decision_id`) REFERENCES `decision` (`id`),
  ADD CONSTRAINT `FKdyphjbupcn84kv11cfw9wv4n1` FOREIGN KEY (`rh_decision_id`) REFERENCES `decision` (`id`),
  ADD CONSTRAINT `FKkcx32o5pn6bcqsedudr0loa3a` FOREIGN KEY (`admin_decision_id`) REFERENCES `decision` (`id`),
  ADD CONSTRAINT `FKl70jtme1rajhimvwjps5k4nnx` FOREIGN KEY (`worker_id`) REFERENCES `worker` (`id`);

--
-- Contraintes pour la table `mission_requests`
--
ALTER TABLE `mission_requests`
  ADD CONSTRAINT `FK6as9v558wx95up9pv41oyvbd` FOREIGN KEY (`secretaire_decision_id`) REFERENCES `decision` (`id`),
  ADD CONSTRAINT `FKb548il48nb3blelmt4m8fgb7l` FOREIGN KEY (`admin_decision_id`) REFERENCES `decision` (`id`),
  ADD CONSTRAINT `FKhe2pwpqsk2mwn2n09w6724tc7` FOREIGN KEY (`rh_decision_id`) REFERENCES `decision` (`id`);

--
-- Contraintes pour la table `mission_request_workers`
--
ALTER TABLE `mission_request_workers`
  ADD CONSTRAINT `FKmepnk3416twu0olpfn5oo16we` FOREIGN KEY (`worker_id`) REFERENCES `worker` (`id`),
  ADD CONSTRAINT `FKnaxlowe1olt44dv9otmw973ww` FOREIGN KEY (`mission_request_id`) REFERENCES `mission_requests` (`id`);

--
-- Contraintes pour la table `notification`
--
ALTER TABLE `notification`
  ADD CONSTRAINT `FK6ain8wypd4advoj0ft74p5l9a` FOREIGN KEY (`recipient_id`) REFERENCES `worker` (`id`);

--
-- Contraintes pour la table `password_reset_token`
--
ALTER TABLE `password_reset_token`
  ADD CONSTRAINT `FKjthxr8d7rmlunj1uv3lt1xvl5` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
