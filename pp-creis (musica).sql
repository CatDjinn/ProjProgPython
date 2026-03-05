-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: database
-- Tempo de geração: 05/03/2026 às 16:05
-- Versão do servidor: 12.2.2-MariaDB-ubu2404
-- Versão do PHP: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `pp-creis`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `Avaliacao`
--

CREATE TABLE `Avaliacao` (
  `id_avaliacao` int(11) NOT NULL,
  `id_utilizador` int(11) NOT NULL,
  `id_musica` int(11) NOT NULL,
  `classificacao_dificuldade` int(11) DEFAULT NULL CHECK (`classificacao_dificuldade` between 1 and 5),
  `comentario` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `Favoritos`
--

CREATE TABLE `Favoritos` (
  `id_favorito` int(11) NOT NULL,
  `id_utilizador` int(11) NOT NULL,
  `id_musica` int(11) NOT NULL,
  `data_adicao` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `Favoritos`
--

INSERT INTO `Favoritos` (`id_favorito`, `id_utilizador`, `id_musica`, `data_adicao`) VALUES
(1, 1, 3, '2026-03-05 15:58:10');

-- --------------------------------------------------------

--
-- Estrutura para tabela `Musica`
--

CREATE TABLE `Musica` (
  `id_musica` int(11) NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `artista` varchar(150) NOT NULL,
  `genero` varchar(100) DEFAULT NULL,
  `bpm` int(11) DEFAULT NULL,
  `compasso` varchar(20) DEFAULT NULL,
  `nivel_dificuldade` enum('iniciante','intermedio','avancado') NOT NULL,
  `descricao_tecnica` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `Musica`
--

INSERT INTO `Musica` (`id_musica`, `titulo`, `artista`, `genero`, `bpm`, `compasso`, `nivel_dificuldade`, `descricao_tecnica`) VALUES
(1, 'Seven Nation Army', 'The White Stripes', NULL, 124, '4/4', 'iniciante', NULL),
(2, 'Smells Like Teen Spirit', 'Nirvana', NULL, 117, '4/4', 'intermedio', NULL),
(3, 'Bleed', 'Meshuggah', NULL, 140, '4/4', 'avancado', NULL),
(4, 'Run to the hills', 'Iron Maiden', NULL, 174, '5/4', 'avancado', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `Musica_Tecnica`
--

CREATE TABLE `Musica_Tecnica` (
  `id_musica` int(11) NOT NULL,
  `id_tecnica` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `Musica_Tecnica`
--

INSERT INTO `Musica_Tecnica` (`id_musica`, `id_tecnica`) VALUES
(1, 1),
(2, 2),
(3, 3),
(3, 4),
(4, 4);

-- --------------------------------------------------------

--
-- Estrutura para tabela `Tecnica`
--

CREATE TABLE `Tecnica` (
  `id_tecnica` int(11) NOT NULL,
  `nome_tecnica` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `Tecnica`
--

INSERT INTO `Tecnica` (`id_tecnica`, `nome_tecnica`, `descricao`) VALUES
(1, 'Rudimentos', NULL),
(2, 'Ghost Notes', NULL),
(3, 'Double Pedal', NULL),
(4, 'Polirritmia', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `Utilizador`
--

CREATE TABLE `Utilizador` (
  `id_utilizador` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `tipo` enum('aluno','professor','admin') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `Utilizador`
--

INSERT INTO `Utilizador` (`id_utilizador`, `nome`, `email`, `password`, `tipo`) VALUES
(1, 'Ana Silva', 'ana@email.com', '1234', 'aluno'),
(2, 'Catarina Reis', 'catarina@email.com', '123456', 'professor'),
(3, 'Admin Sistema', 'admin@email.com', '123456789', 'admin');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `Avaliacao`
--
ALTER TABLE `Avaliacao`
  ADD PRIMARY KEY (`id_avaliacao`),
  ADD KEY `id_utilizador` (`id_utilizador`),
  ADD KEY `id_musica` (`id_musica`);

--
-- Índices de tabela `Favoritos`
--
ALTER TABLE `Favoritos`
  ADD PRIMARY KEY (`id_favorito`),
  ADD UNIQUE KEY `id_utilizador` (`id_utilizador`,`id_musica`),
  ADD KEY `id_musica` (`id_musica`);

--
-- Índices de tabela `Musica`
--
ALTER TABLE `Musica`
  ADD PRIMARY KEY (`id_musica`);

--
-- Índices de tabela `Musica_Tecnica`
--
ALTER TABLE `Musica_Tecnica`
  ADD PRIMARY KEY (`id_musica`,`id_tecnica`),
  ADD KEY `id_tecnica` (`id_tecnica`);

--
-- Índices de tabela `Tecnica`
--
ALTER TABLE `Tecnica`
  ADD PRIMARY KEY (`id_tecnica`);

--
-- Índices de tabela `Utilizador`
--
ALTER TABLE `Utilizador`
  ADD PRIMARY KEY (`id_utilizador`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `Avaliacao`
--
ALTER TABLE `Avaliacao`
  MODIFY `id_avaliacao` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `Favoritos`
--
ALTER TABLE `Favoritos`
  MODIFY `id_favorito` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `Musica`
--
ALTER TABLE `Musica`
  MODIFY `id_musica` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `Tecnica`
--
ALTER TABLE `Tecnica`
  MODIFY `id_tecnica` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `Utilizador`
--
ALTER TABLE `Utilizador`
  MODIFY `id_utilizador` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `Avaliacao`
--
ALTER TABLE `Avaliacao`
  ADD CONSTRAINT `1` FOREIGN KEY (`id_utilizador`) REFERENCES `Utilizador` (`id_utilizador`) ON DELETE CASCADE,
  ADD CONSTRAINT `2` FOREIGN KEY (`id_musica`) REFERENCES `Musica` (`id_musica`) ON DELETE CASCADE;

--
-- Restrições para tabelas `Favoritos`
--
ALTER TABLE `Favoritos`
  ADD CONSTRAINT `1` FOREIGN KEY (`id_utilizador`) REFERENCES `Utilizador` (`id_utilizador`) ON DELETE CASCADE,
  ADD CONSTRAINT `2` FOREIGN KEY (`id_musica`) REFERENCES `Musica` (`id_musica`) ON DELETE CASCADE;

--
-- Restrições para tabelas `Musica_Tecnica`
--
ALTER TABLE `Musica_Tecnica`
  ADD CONSTRAINT `1` FOREIGN KEY (`id_musica`) REFERENCES `Musica` (`id_musica`) ON DELETE CASCADE,
  ADD CONSTRAINT `2` FOREIGN KEY (`id_tecnica`) REFERENCES `Tecnica` (`id_tecnica`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
