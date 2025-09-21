-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : dim. 21 sep. 2025 à 12:53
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
-- Base de données : `dblibrary`
--

-- --------------------------------------------------------

--
-- Structure de la table `authors`
--

CREATE TABLE `authors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `authors`
--

INSERT INTO `authors` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Victor Hugo', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(2, 'Albert Camus', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(3, 'Marcel Proust', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(4, 'Gustave Flaubert', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(5, 'Molière', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(6, 'Émile Zola', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(7, 'Honoré de Balzac', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(8, 'Jean-Paul Sartre', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(9, 'André Gide', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(10, 'François Rabelais', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(11, 'Blaise Pascal', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(12, 'Charles Baudelaire', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(13, 'Arthur Rimbaud', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(14, 'Paul Verlaine', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(15, 'Alphonse de Lamartine', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(16, 'Chateaubriand', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(17, 'Stendhal', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(18, 'Denis Diderot', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(19, 'Voltaire', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(20, 'Montesquieu', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(21, 'Jean-Jacques Rousseau', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(22, 'Pierre Corneille', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(23, 'Jean Racine', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(24, 'Paul Valéry', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(25, 'Guillaume Apollinaire', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(26, 'Jules Verne', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(27, 'Colette', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(28, 'Marguerite Duras', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(29, 'Georges Perec', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(30, 'Boris Vian', '2025-09-20 19:58:46', '2025-09-20 19:58:46'),
(32, 'kader KETATA', '2025-09-20 18:47:17', '2025-09-20 18:47:41'),
(33, 'rotana', '2025-09-21 07:36:55', '2025-09-21 07:36:55');

-- --------------------------------------------------------

--
-- Structure de la table `books`
--

CREATE TABLE `books` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `year` int(11) NOT NULL,
  `author_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `books`
--

INSERT INTO `books` (`id`, `title`, `year`, `author_id`, `created_at`, `updated_at`) VALUES
(1, 'Les Misérables', 1862, 1, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(3, 'L\'Étranger', 1942, 2, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(4, 'La Peste', 1947, 2, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(5, 'À la recherche du temps perdu', 1913, 3, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(6, 'Madame Bovary', 1857, 4, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(7, 'Le Père Goriot', 1835, 7, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(8, 'Germinal', 1885, 6, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(9, 'Candide', 1759, 19, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(10, 'La Nouvelle Héloïse', 1761, 21, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(11, 'Phèdre', 1677, 23, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(12, 'Dom Juan', 1665, 5, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(13, 'Les Fleurs du mal', 1857, 12, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(14, 'Les Confessions', 1782, 21, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(15, 'Discours sur l\'origine de l\'inégalité', 1755, 21, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(16, 'Pensées', 1670, 11, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(17, 'Les Nourritures terrestres', 1897, 9, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(18, 'Les Chants de Maldoror', 1869, 13, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(19, 'Voyage au centre de la Terre', 1864, 26, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(20, 'La Condition humaine', 1933, 28, '2025-09-20 19:59:03', '2025-09-20 19:59:03'),
(21, 'football', 2003, 2, '2025-09-20 18:01:15', '2025-09-20 18:01:15'),
(22, 'les Ingénieurs', 2004, 32, '2025-09-20 18:52:02', '2025-09-20 18:52:02'),
(24, 'les Ing', 2005, 32, '2025-09-20 19:13:08', '2025-09-21 08:23:07'),
(26, 'lesRues', 2010, 32, '2025-09-21 08:39:46', '2025-09-21 08:39:46');

-- --------------------------------------------------------

--
-- Structure de la table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2025_09_20_184309_create_authors_table', 1),
(6, '2025_09_20_192725_create_books_table', 1);

-- --------------------------------------------------------

--
-- Structure de la table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `authors`
--
ALTER TABLE `authors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `authors_name_unique` (`name`);

--
-- Index pour la table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`id`),
  ADD KEY `books_author_id_foreign` (`author_id`);

--
-- Index pour la table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Index pour la table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Index pour la table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `authors`
--
ALTER TABLE `authors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT pour la table `books`
--
ALTER TABLE `books`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT pour la table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `books`
--
ALTER TABLE `books`
  ADD CONSTRAINT `books_author_id_foreign` FOREIGN KEY (`author_id`) REFERENCES `authors` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
