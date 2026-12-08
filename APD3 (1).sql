CREATE DATABASE  IF NOT EXISTS `projeto_sistema_educacional` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_bin */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `projeto_sistema_educacional`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: projeto_sistema_educacional
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `administrador`
--

DROP TABLE IF EXISTS `administrador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `administrador` (
  `cod_adm` int NOT NULL AUTO_INCREMENT,
  `fk_id_usuario` int NOT NULL,
  PRIMARY KEY (`cod_adm`),
  KEY `administrador_ibfk_1` (`fk_id_usuario`),
  CONSTRAINT `administrador_ibfk_1` FOREIGN KEY (`fk_id_usuario`) REFERENCES `usuarios` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `administrador`
--

LOCK TABLES `administrador` WRITE;
/*!40000 ALTER TABLE `administrador` DISABLE KEYS */;
INSERT INTO `administrador` VALUES (1,1),(2,2),(3,3);
/*!40000 ALTER TABLE `administrador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `alunos`
--

DROP TABLE IF EXISTS `alunos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alunos` (
  `matricula` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(45) COLLATE utf8mb4_bin NOT NULL,
  `senha` varchar(20) COLLATE utf8mb4_bin NOT NULL,
  `id_usuario` int NOT NULL,
  `fk_nivel_ensino` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  PRIMARY KEY (`matricula`),
  KEY `alunos_ibfk_1` (`id_usuario`),
  KEY `fk_aluno_nivel_ensino` (`fk_nivel_ensino`),
  CONSTRAINT `alunos_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  CONSTRAINT `fk_aluno_nivel_ensino` FOREIGN KEY (`fk_nivel_ensino`) REFERENCES `nivel_ensino` (`nivel`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alunos`
--

LOCK TABLES `alunos` WRITE;
/*!40000 ALTER TABLE `alunos` DISABLE KEYS */;
INSERT INTO `alunos` VALUES (1,'Ana Clara Souza','aluno101',4,'Fundamental'),(2,'Bruno Oliveira','aluno102',5,'Médio'),(3,'Camila Rocha','aluno103',6,'Superior'),(4,'Diego Santos','aluno104',7,'Médio'),(5,'Eduarda Costa','aluno105',8,'Fundamental');
/*!40000 ALTER TABLE `alunos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conteudos`
--

DROP TABLE IF EXISTS `conteudos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conteudos` (
  `id_conteudo` int NOT NULL AUTO_INCREMENT,
  `titulo` varchar(45) COLLATE utf8mb4_bin DEFAULT NULL,
  `descricao` varchar(45) COLLATE utf8mb4_bin DEFAULT NULL,
  `materia` varchar(45) COLLATE utf8mb4_bin DEFAULT NULL,
  `fk_nivel_ensino` varchar(15) COLLATE utf8mb4_bin NOT NULL,
  PRIMARY KEY (`id_conteudo`),
  KEY `fk_nivel_ensino` (`fk_nivel_ensino`),
  CONSTRAINT `fk_nivel_ensino` FOREIGN KEY (`fk_nivel_ensino`) REFERENCES `nivel_ensino` (`nivel`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conteudos`
--

LOCK TABLES `conteudos` WRITE;
/*!40000 ALTER TABLE `conteudos` DISABLE KEYS */;
INSERT INTO `conteudos` VALUES (1,'Frações e Decimais','Operações básicas com frações','Matemática','Fundamental'),(2,'Equações do 2º Grau','Fórmula de Bhaskara e aplicações','Matemática','Médio'),(3,'Cálculo Diferencial I','Limites e derivadas iniciais','Matemática','Superior'),(4,'Revolução Industrial','Impactos sociais no século XVIII','História','Médio'),(5,'Brasil Colônia','Ciclo do açúcar e mineração','História','Fundamental'),(6,'Leis de Newton','Dinâmica e forças fundamentais','Física','Médio'),(7,'Estrutura de Dados','Árvores binárias e grafos','Computação','Superior');
/*!40000 ALTER TABLE `conteudos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gerenciamento`
--

DROP TABLE IF EXISTS `gerenciamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gerenciamento` (
  `data_acesso` date NOT NULL,
  `modificacao` varchar(45) COLLATE utf8mb4_0900_as_ci DEFAULT NULL,
  `fk_administrador` int NOT NULL,
  `fk_id_conteudo` int NOT NULL,
  PRIMARY KEY (`data_acesso`,`fk_administrador`,`fk_id_conteudo`),
  KEY `fk_administrador_idx` (`fk_administrador`),
  KEY `fk_id_conteudo_idx` (`fk_id_conteudo`),
  CONSTRAINT `fk_administrador` FOREIGN KEY (`fk_administrador`) REFERENCES `administrador` (`cod_adm`),
  CONSTRAINT `fk_id_conteudo` FOREIGN KEY (`fk_id_conteudo`) REFERENCES `conteudos` (`id_conteudo`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gerenciamento`
--

LOCK TABLES `gerenciamento` WRITE;
/*!40000 ALTER TABLE `gerenciamento` DISABLE KEYS */;
INSERT INTO `gerenciamento` VALUES ('2026-11-10','Criação do material inicial',1,1),('2026-11-12','Revisão de exercícios',1,2),('2026-11-15','Inserção de bibliografia',1,3),('2026-11-18','Atualização de imagens',2,4),('2026-11-20','Correção ortográfica',2,5),('2026-11-25','Publicação de videoaula',1,6),('2026-12-01','Revisão final do semestre',2,2);
/*!40000 ALTER TABLE `gerenciamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nivel_ensino`
--

DROP TABLE IF EXISTS `nivel_ensino`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nivel_ensino` (
  `nivel` varchar(15) COLLATE utf8mb4_bin NOT NULL,
  PRIMARY KEY (`nivel`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nivel_ensino`
--

LOCK TABLES `nivel_ensino` WRITE;
/*!40000 ALTER TABLE `nivel_ensino` DISABLE KEYS */;
INSERT INTO `nivel_ensino` VALUES ('Fundamental'),('Médio'),('Superior'),('Técnico');
/*!40000 ALTER TABLE `nivel_ensino` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(45) COLLATE utf8mb4_0900_as_ci NOT NULL,
  `email` varchar(50) COLLATE utf8mb4_0900_as_ci NOT NULL,
  `senha` varchar(25) COLLATE utf8mb4_0900_as_ci NOT NULL,
  PRIMARY KEY (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Carlos Mendes','carlos.adm@escola.edu.br','adm123'),(2,'Fernanda Lima','fernanda.adm@escola.edu.br','adm456'),(3,'Roberto Dias','roberto.adm@escola.edu.br','adm789'),(4,'Ana Clara Souza','ana.souza@aluno.edu.br','aluno101'),(5,'Bruno Oliveira','bruno.oli@aluno.edu.br','aluno102'),(6,'Camila Rocha','camila.rocha@aluno.edu.br','aluno103'),(7,'Diego Santos','diego.santos@aluno.edu.br','aluno104'),(8,'Eduarda Costa','eduarda.costa@aluno.edu.br','aluno105'),(9,'Gabriel Nunes','gabriel.nunes@visitante.edu.br','visit999');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-07  9:57:09
