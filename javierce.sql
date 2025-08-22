CREATE DATABASE  IF NOT EXISTS `java_salao_s` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `java_salao_s`;
-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: java_salao_s
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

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
  `idAdministrador` int(11) NOT NULL AUTO_INCREMENT,
  `idUsuario` int(11) NOT NULL,
  PRIMARY KEY (`idAdministrador`),
  UNIQUE KEY `idUsuario` (`idUsuario`),
  CONSTRAINT `administrador_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuarios` (`idUsuario`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `administrador`
--

LOCK TABLES `administrador` WRITE;
/*!40000 ALTER TABLE `administrador` DISABLE KEYS */;
INSERT INTO `administrador` VALUES (1,1);
/*!40000 ALTER TABLE `administrador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `agendamentos`
--

DROP TABLE IF EXISTS `agendamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `agendamentos` (
  `id_agendamento` int(11) NOT NULL AUTO_INCREMENT,
  `id_cliente_usuario` int(11) NOT NULL,
  `id_profissional_usuario` int(11) NOT NULL,
  `id_servico` int(11) NOT NULL,
  `data_hora_inicio` datetime NOT NULL,
  `data_hora_fim` datetime NOT NULL,
  `observacoes` text DEFAULT NULL,
  `status` enum('Confirmado','Concluido','Cancelado') DEFAULT 'Confirmado',
  PRIMARY KEY (`id_agendamento`),
  KEY `id_cliente_usuario` (`id_cliente_usuario`),
  KEY `id_servico` (`id_servico`),
  KEY `idx_agendamento_profissional_data` (`id_profissional_usuario`,`data_hora_inicio`),
  CONSTRAINT `agendamentos_ibfk_1` FOREIGN KEY (`id_cliente_usuario`) REFERENCES `usuarios` (`idUsuario`) ON DELETE CASCADE,
  CONSTRAINT `agendamentos_ibfk_2` FOREIGN KEY (`id_profissional_usuario`) REFERENCES `usuarios` (`idUsuario`) ON DELETE CASCADE,
  CONSTRAINT `agendamentos_ibfk_3` FOREIGN KEY (`id_servico`) REFERENCES `servicos` (`id_servico`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agendamentos`
--

LOCK TABLES `agendamentos` WRITE;
/*!40000 ALTER TABLE `agendamentos` DISABLE KEYS */;
INSERT INTO `agendamentos` VALUES (1,8,3,1,'2025-07-02 09:00:00','2025-07-02 10:00:00',NULL,'Confirmado'),(3,8,3,3,'2025-07-02 11:00:00','2025-07-02 15:00:00',NULL,'Confirmado'),(5,9,3,1,'2025-07-05 09:00:00','2025-07-05 10:00:00',NULL,'Confirmado');
/*!40000 ALTER TABLE `agendamentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `idCliente` int(11) NOT NULL AUTO_INCREMENT,
  `idUsuario` int(11) NOT NULL,
  `alergias` text DEFAULT NULL COMMENT 'Informações importantes sobre alergias do cliente',
  PRIMARY KEY (`idCliente`),
  UNIQUE KEY `idUsuario` (`idUsuario`),
  CONSTRAINT `cliente_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuarios` (`idUsuario`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,2,'Tinta de cabelo, Esmalte, Cera, Henna'),(2,8,'Tinta de cabelo, Esmalte, Cera, Henna'),(3,9,'Tinta de cabelo, Cera');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `niveis`
--

DROP TABLE IF EXISTS `niveis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `niveis` (
  `id_nivel` int(11) NOT NULL AUTO_INCREMENT,
  `descricao` varchar(50) NOT NULL,
  PRIMARY KEY (`id_nivel`),
  UNIQUE KEY `descricao` (`descricao`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `niveis`
--

LOCK TABLES `niveis` WRITE;
/*!40000 ALTER TABLE `niveis` DISABLE KEYS */;
INSERT INTO `niveis` VALUES (3,'admin'),(1,'cliente'),(2,'profissional');
/*!40000 ALTER TABLE `niveis` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `profissionais_servicos`
--

DROP TABLE IF EXISTS `profissionais_servicos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `profissionais_servicos` (
  `id_profissional_usuario` int(11) NOT NULL COMMENT 'FK para usuarios.idUsuario do profissional',
  `id_servico` int(11) NOT NULL,
  PRIMARY KEY (`id_profissional_usuario`,`id_servico`),
  KEY `id_servico` (`id_servico`),
  CONSTRAINT `profissionais_servicos_ibfk_1` FOREIGN KEY (`id_profissional_usuario`) REFERENCES `usuarios` (`idUsuario`) ON DELETE CASCADE,
  CONSTRAINT `profissionais_servicos_ibfk_2` FOREIGN KEY (`id_servico`) REFERENCES `servicos` (`id_servico`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `profissionais_servicos`
--

LOCK TABLES `profissionais_servicos` WRITE;
/*!40000 ALTER TABLE `profissionais_servicos` DISABLE KEYS */;
INSERT INTO `profissionais_servicos` VALUES (3,1),(3,3),(3,4),(3,7),(3,14),(4,1),(4,14),(5,3),(5,7),(5,8),(5,10),(5,11),(5,12),(6,3),(6,4),(6,7),(6,10),(7,3),(7,4),(7,7),(7,8),(7,9),(7,10);
/*!40000 ALTER TABLE `profissionais_servicos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `profissional`
--

DROP TABLE IF EXISTS `profissional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `profissional` (
  `idProfissional` int(11) NOT NULL AUTO_INCREMENT,
  `idUsuario` int(11) NOT NULL,
  `especialidade` varchar(255) DEFAULT NULL COMMENT 'Campo descritivo para exibir no perfil',
  PRIMARY KEY (`idProfissional`),
  UNIQUE KEY `idUsuario` (`idUsuario`),
  CONSTRAINT `profissional_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuarios` (`idUsuario`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `profissional`
--

LOCK TABLES `profissional` WRITE;
/*!40000 ALTER TABLE `profissional` DISABLE KEYS */;
INSERT INTO `profissional` VALUES (1,3,'Corte Masculino'),(2,4,'Barba e Corte Masculino'),(3,5,'Depiladora, Maquiadora e Cabeleireira'),(4,6,'Corte, Escova e Maquiagem'),(5,7,'Cabeleireira, Maquiadora e Designer de Sobrancelhas');
/*!40000 ALTER TABLE `profissional` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `servicos`
--

DROP TABLE IF EXISTS `servicos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicos` (
  `id_servico` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `duracao_minutos` int(11) NOT NULL,
  `preco` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_servico`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicos`
--

LOCK TABLES `servicos` WRITE;
/*!40000 ALTER TABLE `servicos` DISABLE KEYS */;
INSERT INTO `servicos` VALUES (1,'Corte Masculino','Exemplos: undercut, corte militar, mullet, fade (degradê), corte texturizado, americano, etc.',60,80.00),(3,'Luzes','Técnica de coloração capilar que consiste em clarear mechas específicas do cabelo, criando um contraste com a cor natural dos fios e adicionando dimensão, profundidade e brilho',240,400.00),(4,'Corte Feminino','Exemplos: long bob, pixie, chanel, shaggy, blunt, cortes em camadas, etc.',90,100.00),(5,'Manicure','Manicure simples com esmalte, em gel, acrílico, porcelana, imersão em pó, além de diferentes tipos de alongamento como fibra de vidro e unhas postiças',45,35.00),(6,'Pedicure','Pedicure simples com esmalte, esmaltação em gel e decorada.',45,35.00),(7,'Coloração','A coloração pode ser feita para cobrir cabelos brancos, mudar para uma cor desejada, ou simplesmente para renovar o visual. ',120,150.00),(8,'Design de Sobrancelhas','Técnica de estética que visa harmonizar o formato das sobrancelhas com o rosto de cada pessoa, realçando o olhar e a expressão facial.',45,45.00),(9,'Design de Cílios','Embelezamento do olhar através da aplicação de extensões de cílios, visando realçar a beleza natural e criar um visual personalizado para cada cliente.',180,150.00),(10,'Maquiagem Profissional','Arte e técnica de aplicar produtos de beleza no rosto e corpo para realçar a beleza, corrigir imperfeições ou criar efeitos especiais.',90,130.00),(11,'Drenagem Linfática','Técnica de massagem manual que visa estimular o sistema linfático, responsável pela remoção de fluidos e resíduos do corpo, para eliminar o excesso de líquido e reduzir o inchaço.',60,145.00),(12,'Massagem Relaxante','Prática terapêutica milenar que envolve a manipulação dos tecidos moles do corpo, como músculos, tendões e ligamentos, através de toques e movimentos específicos. ',60,170.00),(14,'Barba','Higiene e cuidado pessoal para homens, com modelagem da barba.',30,40.00);
/*!40000 ALTER TABLE `servicos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `idUsuario` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `id_nivel` int(11) NOT NULL DEFAULT 1,
  `cpf` varchar(14) NOT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `cep` varchar(9) DEFAULT NULL,
  `endereco` varchar(100) DEFAULT NULL,
  `bairro` varchar(50) DEFAULT NULL,
  `cidade` varchar(50) DEFAULT NULL,
  `uf` varchar(2) DEFAULT NULL,
  `ativo` enum('N','S') DEFAULT 'S',
  `dt_nasc` date DEFAULT NULL,
  PRIMARY KEY (`idUsuario`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `cpf` (`cpf`),
  KEY `id_nivel` (`id_nivel`),
  CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`id_nivel`) REFERENCES `niveis` (`id_nivel`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Admin','admin@localhost','admin',NULL,3,'111.111.111-11','2025-07-01 22:06:00',NULL,NULL,NULL,NULL,NULL,'S','1990-01-01'),(2,'Maria Eduarda','madu@gmail.com','123','24992674718',1,'16023988792','2025-07-01 22:15:39','07115-000','Avenida Salgado Filho','Centro','Guarulhos','SP','S','2005-10-21'),(3,'Jânio Xavier dos Santos','janioxsantos@gmail.com','123456','11980188414',2,'89700350606','2025-07-01 22:43:49','05051-001','Rua Tito 1725','Vila Romana','São Paulo','SP','S','1972-01-05'),(4,'Jânio Gonçalves Xavier','janiox11@gmail.com','12345','11988511123',2,'43464968579','2025-07-01 22:57:16','05051-001','Rua Tito 1725','Vila Romana','São Paulo','SP','S','2005-06-25'),(5,'Divina Gonçalves do Nascimento Xavier','divinagn@gmail.com','1234','11980799110',2,'29880985679','2025-07-01 22:58:36','05051-001','Rua Tito 1725','Vila Romana','São Paulo','SP','S','1980-07-11'),(6,'Manuela Gonçalves Xavier','manu@gmail.com','9874','11956847596',2,'45426355879','2025-07-01 22:59:33','05051-001','Rua Tito 1725','Vila Romana','São Paulo','SP','S','2008-02-11'),(7,'Nathalie Gonçalves Xavier','nath@gmail.com','0123','11962934139',2,'45645876895','2025-07-01 23:00:41','05051-001','Rua Tito 1725','Vila Romana','São Paulo','SP','S','2003-01-16'),(8,'Gabriel Feitoza da Silva','gabriel@gmail.com','123','11974700649',1,'49343261896','2025-07-01 23:12:18','01153-000','Rua Vitorino Carmilo','Barra Funda','São Paulo','SP','S','2003-08-04'),(9,'Cleber','cleber@localhost','123','11974700647',1,'88899966635','2025-07-01 23:44:46','01153-000','Rua Vitorino Carmilo','Barra Funda','São Paulo','SP','S','2000-05-05');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'java_salao_s'
--

--
-- Dumping routines for database 'java_salao_s'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-07-02  0:50:16
