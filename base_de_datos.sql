# ************************************************************
# Sequel Ace SQL dump
# Versión 20104
#
# https://sequel-ace.com/
# https://github.com/Sequel-Ace/Sequel-Ace
#
# Equipo: 127.0.0.1 (MySQL 12.3.2-MariaDB)
# Base de datos: zynchro_db
# Tiempo de generación: 2026-08-08 00:59:48 +0000
# ************************************************************


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
SET NAMES utf8mb4;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE='NO_AUTO_VALUE_ON_ZERO', SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


# Volcado de tabla auth_group
# ------------------------------------------------------------

DROP TABLE IF EXISTS `auth_group`;

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



# Volcado de tabla auth_group_permissions
# ------------------------------------------------------------

DROP TABLE IF EXISTS `auth_group_permissions`;

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



# Volcado de tabla auth_permission
# ------------------------------------------------------------

DROP TABLE IF EXISTS `auth_permission`;

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`)
VALUES
	(1,'Can add log entry',1,'add_logentry'),
	(2,'Can change log entry',1,'change_logentry'),
	(3,'Can delete log entry',1,'delete_logentry'),
	(4,'Can view log entry',1,'view_logentry'),
	(5,'Can add permission',3,'add_permission'),
	(6,'Can change permission',3,'change_permission'),
	(7,'Can delete permission',3,'delete_permission'),
	(8,'Can view permission',3,'view_permission'),
	(9,'Can add group',2,'add_group'),
	(10,'Can change group',2,'change_group'),
	(11,'Can delete group',2,'delete_group'),
	(12,'Can view group',2,'view_group'),
	(13,'Can add user',4,'add_user'),
	(14,'Can change user',4,'change_user'),
	(15,'Can delete user',4,'delete_user'),
	(16,'Can view user',4,'view_user'),
	(17,'Can add content type',5,'add_contenttype'),
	(18,'Can change content type',5,'change_contenttype'),
	(19,'Can delete content type',5,'delete_contenttype'),
	(20,'Can view content type',5,'view_contenttype'),
	(21,'Can add session',6,'add_session'),
	(22,'Can change session',6,'change_session'),
	(23,'Can delete session',6,'delete_session'),
	(24,'Can view session',6,'view_session'),
	(25,'Can add categoria',7,'add_categoria'),
	(26,'Can change categoria',7,'change_categoria'),
	(27,'Can delete categoria',7,'delete_categoria'),
	(28,'Can view categoria',7,'view_categoria'),
	(29,'Can add empleado',10,'add_empleado'),
	(30,'Can change empleado',10,'change_empleado'),
	(31,'Can delete empleado',10,'delete_empleado'),
	(32,'Can view empleado',10,'view_empleado'),
	(33,'Can add mesa',11,'add_mesa'),
	(34,'Can change mesa',11,'change_mesa'),
	(35,'Can delete mesa',11,'delete_mesa'),
	(36,'Can view mesa',11,'view_mesa'),
	(37,'Can add comanda',8,'add_comanda'),
	(38,'Can change comanda',8,'change_comanda'),
	(39,'Can delete comanda',8,'delete_comanda'),
	(40,'Can view comanda',8,'view_comanda'),
	(41,'Can add platillo',12,'add_platillo'),
	(42,'Can change platillo',12,'change_platillo'),
	(43,'Can delete platillo',12,'delete_platillo'),
	(44,'Can view platillo',12,'view_platillo'),
	(45,'Can add detalle comanda',9,'add_detallecomanda'),
	(46,'Can change detalle comanda',9,'change_detallecomanda'),
	(47,'Can delete detalle comanda',9,'delete_detallecomanda'),
	(48,'Can view detalle comanda',9,'view_detallecomanda'),
	(49,'Can add turno',13,'add_turno'),
	(50,'Can change turno',13,'change_turno'),
	(51,'Can delete turno',13,'delete_turno'),
	(52,'Can view turno',13,'view_turno'),
	(53,'Can add corte caja',14,'add_cortecaja'),
	(54,'Can change corte caja',14,'change_cortecaja'),
	(55,'Can delete corte caja',14,'delete_cortecaja'),
	(56,'Can view corte caja',14,'view_cortecaja');

/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;


# Volcado de tabla auth_user
# ------------------------------------------------------------

DROP TABLE IF EXISTS `auth_user`;

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`)
VALUES
	(1,'pbkdf2_sha256$1200000$ua1gUkCe0zVqQxX4jXEPOR$dCFfSlYPGcRSQ4iBpeqiL4n+qBbv7styDs6wXQ7quY0=','2026-07-25 15:52:52.668595',1,'edgar','','','',1,1,'2026-07-18 00:10:56.525610');

/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;


# Volcado de tabla auth_user_groups
# ------------------------------------------------------------

DROP TABLE IF EXISTS `auth_user_groups`;

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



# Volcado de tabla auth_user_user_permissions
# ------------------------------------------------------------

DROP TABLE IF EXISTS `auth_user_user_permissions`;

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



# Volcado de tabla django_admin_log
# ------------------------------------------------------------

DROP TABLE IF EXISTS `django_admin_log`;

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`)
VALUES
	(1,'2026-07-18 00:41:57.742796','1','Bebidas',1,'[{\"added\": {}}]',7,1),
	(2,'2026-07-18 00:42:39.545565','1','Bebidas',2,'[]',7,1),
	(3,'2026-07-18 00:43:32.243671','2','Postres',1,'[{\"added\": {}}]',7,1),
	(4,'2026-07-18 00:43:59.632106','3','Entradas',1,'[{\"added\": {}}]',7,1),
	(5,'2026-07-18 00:44:35.571907','4','Cortes de carne',1,'[{\"added\": {}}]',7,1),
	(6,'2026-07-18 00:44:40.512573','5','Ensalada',1,'[{\"added\": {}}]',7,1),
	(7,'2026-07-18 00:45:25.383250','3','Sopas',2,'[{\"changed\": {\"fields\": [\"Nombre\"]}}]',7,1),
	(8,'2026-07-18 00:45:30.215706','6','Pastas',1,'[{\"added\": {}}]',7,1),
	(9,'2026-07-18 00:46:01.197296','1','Juanito - MESERO',1,'[{\"added\": {}}]',10,1),
	(10,'2026-07-18 00:46:42.050498','2','Martha - CAJERO',1,'[{\"added\": {}}]',10,1),
	(11,'2026-07-18 00:47:06.648640','3','Pedro - COCINERO',1,'[{\"added\": {}}]',10,1),
	(12,'2026-07-18 00:47:52.651607','4','Francisco - MESERO',1,'[{\"added\": {}}]',10,1),
	(13,'2026-07-18 00:48:08.098713','3','Pedro - COCINERO',2,'[{\"changed\": {\"fields\": [\"Pin acceso\"]}}]',10,1),
	(14,'2026-07-18 00:48:21.598400','5','Fatima - COCINERO',1,'[{\"added\": {}}]',10,1),
	(15,'2026-07-18 00:48:50.200243','6','Kevin - CAJERO',1,'[{\"added\": {}}]',10,1),
	(16,'2026-07-18 00:49:33.746298','1','Mesa 1',1,'[{\"added\": {}}]',11,1),
	(17,'2026-07-18 00:49:44.668826','2','Mesa 2',1,'[{\"added\": {}}]',11,1),
	(18,'2026-07-18 00:49:58.381524','3','Mesa 3',1,'[{\"added\": {}}]',11,1),
	(19,'2026-07-18 00:50:05.758867','4','Mesa 4',1,'[{\"added\": {}}]',11,1),
	(20,'2026-07-18 00:50:14.751061','5','Mesa 5',1,'[{\"added\": {}}]',11,1),
	(21,'2026-07-18 00:51:50.174502','1','Agua Natural',1,'[{\"added\": {}}]',12,1),
	(22,'2026-07-18 00:52:46.656907','2','Agua de sabor',1,'[{\"added\": {}}]',12,1),
	(23,'2026-07-18 00:53:34.292474','3','Refresco',1,'[{\"added\": {}}]',12,1),
	(24,'2026-07-18 00:55:08.017580','4','Bebida alcoholica',1,'[{\"added\": {}}]',12,1),
	(25,'2026-07-18 00:58:17.393927','5','Bebida caliente',1,'[{\"added\": {}}]',12,1),
	(26,'2026-07-18 00:59:54.338276','7','Pan',1,'[{\"added\": {}}]',7,1),
	(27,'2026-07-18 01:01:28.759980','6','Pan 1',1,'[{\"added\": {}}]',12,1),
	(28,'2026-07-18 01:01:53.719145','7','Pan 2',1,'[{\"added\": {}}]',12,1),
	(29,'2026-07-18 01:02:23.702860','8','Pan 3',1,'[{\"added\": {}}]',12,1),
	(30,'2026-07-18 01:02:55.327847','9','Pan 4',1,'[{\"added\": {}}]',12,1),
	(31,'2026-07-18 01:03:39.972247','10','Pan 5',1,'[{\"added\": {}}]',12,1),
	(32,'2026-07-18 01:04:08.385346','11','Pan 6',1,'[{\"added\": {}}]',12,1),
	(33,'2026-07-18 01:04:34.954409','12','Pan 7',1,'[{\"added\": {}}]',12,1),
	(34,'2026-07-18 01:07:57.052771','13','Arrachera',1,'[{\"added\": {}}]',12,1),
	(35,'2026-07-18 01:09:05.129847','14','Sabana de res',1,'[{\"added\": {}}]',12,1),
	(36,'2026-07-18 01:09:55.153143','15','Cecina',1,'[{\"added\": {}}]',12,1),
	(37,'2026-07-18 01:12:13.632679','16','Costilla a la parrilla',1,'[{\"added\": {}}]',12,1),
	(38,'2026-07-18 01:13:10.022534','17','Pay de limon',1,'[{\"added\": {}}]',12,1),
	(39,'2026-07-18 01:13:40.016543','18','Arroz con leche',1,'[{\"added\": {}}]',12,1),
	(40,'2026-07-18 01:14:50.568344','19','Flan',1,'[{\"added\": {}}]',12,1),
	(41,'2026-07-18 01:16:38.262995','20','Helado',1,'[{\"added\": {}}]',12,1),
	(42,'2026-07-18 01:18:26.029287','21','Sopa de fideos',1,'[{\"added\": {}}]',12,1),
	(43,'2026-07-18 01:19:35.696605','22','Sopa de Azteca',1,'[{\"added\": {}}]',12,1),
	(44,'2026-07-18 01:21:59.415199','23','Enasalada Cesar',1,'[{\"added\": {}}]',12,1),
	(45,'2026-07-18 01:25:16.974980','24','Ensalada griega',1,'[{\"added\": {}}]',12,1),
	(46,'2026-07-18 01:26:44.451283','25','Ensalada Waldorf',1,'[{\"added\": {}}]',12,1),
	(47,'2026-07-18 01:30:17.263516','26','Spagheti alla Bolognese',1,'[{\"added\": {}}]',12,1),
	(48,'2026-07-18 01:32:19.480452','27','Alfredo con pollo',1,'[{\"added\": {}}]',12,1),
	(49,'2026-07-18 01:34:18.801035','28','Fusilli al pesto',1,'[{\"added\": {}}]',12,1),
	(50,'2026-07-18 01:39:38.089934','12','Concha',2,'[{\"changed\": {\"fields\": [\"Nombre\", \"Descripcion\"]}}]',12,1),
	(51,'2026-07-18 01:40:55.367662','1','Comanda #1 - Mesa 1',1,'[{\"added\": {}}]',8,1),
	(52,'2026-07-18 01:41:12.998758','7','edgar - ADMIN',1,'[{\"added\": {}}]',10,1),
	(53,'2026-07-18 01:41:29.602458','8','ximena - ADMIN',1,'[{\"added\": {}}]',10,1),
	(54,'2026-07-18 01:43:03.330547','1','1x Spagheti alla Bolognese',1,'[{\"added\": {}}]',9,1),
	(55,'2026-07-21 00:48:51.321738','26','Spagheti a la Bolognese',2,'[{\"changed\": {\"fields\": [\"Nombre\"]}}]',12,1),
	(56,'2026-07-21 01:37:31.039927','28','Fusilli al pesto',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(57,'2026-07-21 01:37:35.766294','27','Alfredo con pollo',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(58,'2026-07-21 01:37:39.217957','26','Spagheti a la Bolognese',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(59,'2026-07-21 01:37:44.914962','24','Ensalada griega',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(60,'2026-07-21 01:37:50.555970','23','Enasalada Cesar',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(61,'2026-07-21 01:37:55.756448','22','Sopa de Azteca',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(62,'2026-07-21 01:38:00.383872','21','Sopa de fideos',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(63,'2026-07-21 01:38:05.523484','20','Helado',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(64,'2026-07-21 01:38:10.448283','19','Flan',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(65,'2026-07-21 01:38:14.488608','18','Arroz con leche',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(66,'2026-07-21 01:38:18.093797','17','Pay de limon',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(67,'2026-07-21 01:38:23.961969','16','Costilla a la parrilla',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(68,'2026-07-21 01:38:28.338196','15','Cecina',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(69,'2026-07-21 01:38:33.325023','14','Sabana de res',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(70,'2026-07-21 01:38:38.615621','13','Arrachera',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(71,'2026-07-21 01:38:42.055482','13','Arrachera',2,'[]',12,1),
	(72,'2026-07-21 01:38:48.758833','12','Concha',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(73,'2026-07-21 01:38:54.691412','11','Pan 6',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(74,'2026-07-21 01:38:58.782577','10','Pan 5',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(75,'2026-07-21 01:39:05.185202','9','Pan 4',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(76,'2026-07-21 01:39:10.215903','8','Pan 3',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(77,'2026-07-21 01:39:15.536199','7','Pan 2',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(78,'2026-07-21 01:39:19.573284','6','Pan 1',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(79,'2026-07-21 01:39:24.684809','5','Bebida caliente',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(80,'2026-07-21 01:39:30.552463','4','Bebida alcoholica',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(81,'2026-07-21 01:39:36.252294','3','Refresco',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(82,'2026-07-21 01:39:42.443393','2','Agua de sabor',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(83,'2026-07-21 01:39:47.784392','1','Agua Natural',2,'[{\"changed\": {\"fields\": [\"Stock\"]}}]',12,1),
	(84,'2026-07-21 18:00:14.158459','2','Mesa 2',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',11,1),
	(85,'2026-07-21 20:16:53.740464','4','Mesa 4',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',11,1),
	(86,'2026-07-21 20:16:57.570788','5','Mesa 5',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',11,1),
	(87,'2026-07-21 20:17:01.922356','3','Mesa 3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',11,1),
	(88,'2026-07-21 20:27:23.099993','2','Comanda #2 - Mesa 2',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',8,1),
	(89,'2026-07-25 15:53:07.406424','8','ximena - TECNICO',2,'[{\"changed\": {\"fields\": [\"Rol\"]}}]',10,1);

/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;


# Volcado de tabla django_content_type
# ------------------------------------------------------------

DROP TABLE IF EXISTS `django_content_type`;

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;

INSERT INTO `django_content_type` (`id`, `app_label`, `model`)
VALUES
	(1,'admin','logentry'),
	(2,'auth','group'),
	(3,'auth','permission'),
	(4,'auth','user'),
	(5,'contenttypes','contenttype'),
	(7,'restaurante','categoria'),
	(8,'restaurante','comanda'),
	(14,'restaurante','cortecaja'),
	(9,'restaurante','detallecomanda'),
	(10,'restaurante','empleado'),
	(11,'restaurante','mesa'),
	(12,'restaurante','platillo'),
	(13,'restaurante','turno'),
	(6,'sessions','session');

/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;


# Volcado de tabla django_migrations
# ------------------------------------------------------------

DROP TABLE IF EXISTS `django_migrations`;

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`)
VALUES
	(1,'contenttypes','0001_initial','2026-07-18 00:06:58.765060'),
	(2,'auth','0001_initial','2026-07-18 00:06:59.528409'),
	(3,'admin','0001_initial','2026-07-18 00:06:59.670851'),
	(4,'admin','0002_logentry_remove_auto_add','2026-07-18 00:06:59.675736'),
	(5,'admin','0003_logentry_add_action_flag_choices','2026-07-18 00:06:59.680028'),
	(6,'contenttypes','0002_remove_content_type_name','2026-07-18 00:06:59.778838'),
	(7,'auth','0002_alter_permission_name_max_length','2026-07-18 00:06:59.828974'),
	(8,'auth','0003_alter_user_email_max_length','2026-07-18 00:06:59.876854'),
	(9,'auth','0004_alter_user_username_opts','2026-07-18 00:06:59.883156'),
	(10,'auth','0005_alter_user_last_login_null','2026-07-18 00:06:59.936805'),
	(11,'auth','0006_require_contenttypes_0002','2026-07-18 00:06:59.937790'),
	(12,'auth','0007_alter_validators_add_error_messages','2026-07-18 00:06:59.941614'),
	(13,'auth','0008_alter_user_username_max_length','2026-07-18 00:06:59.990714'),
	(14,'auth','0009_alter_user_last_name_max_length','2026-07-18 00:07:00.041825'),
	(15,'auth','0010_alter_group_name_max_length','2026-07-18 00:07:00.093875'),
	(16,'auth','0011_update_proxy_permissions','2026-07-18 00:07:00.098868'),
	(17,'auth','0012_alter_user_first_name_max_length','2026-07-18 00:07:00.149865'),
	(18,'restaurante','0001_initial','2026-07-18 00:07:00.589303'),
	(19,'sessions','0001_initial','2026-07-18 00:07:00.669135'),
	(20,'restaurante','0002_platillo_stock','2026-07-21 01:31:58.353149'),
	(21,'restaurante','0003_alter_comanda_estado_turno','2026-07-21 18:30:31.920149'),
	(22,'restaurante','0004_rename_notas_extra_detallecomanda_comentarios','2026-07-25 14:10:49.561021'),
	(23,'restaurante','0005_comanda_metodo_pago_comanda_propina','2026-07-25 14:22:18.354232'),
	(24,'restaurante','0006_empleado_activo','2026-07-25 14:44:30.141890'),
	(25,'restaurante','0007_comanda_corte_realizado_cortecaja','2026-07-25 15:03:49.214015');

/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;


# Volcado de tabla django_session
# ------------------------------------------------------------

DROP TABLE IF EXISTS `django_session`;

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`)
VALUES
	('67p42xvvz2txqa5bgf9x8oy8vm79aqme','.eJyrVkrNLchJTUzJj89MUbIy00Hw8_Jzk4pSlayUvFPLMvOUkGSK8nOAws6OXq5B_kq1AB6uFsk:1wsRpU:1T59OE1F28K2q6uYtYPZqJqa0KsumuSnN0NBmqodpII','2026-08-21 21:10:12.426544'),
	('bolx5b2c4z1ee9w24r6efetr9p6qlgxr','.eJyrVkrNLchJTUzJj89MUbIy1kHw8_Jzk4pSlayUAlJTivKVkGSK8nOAws7-zp5-rkH-SrUATE8XYQ:1wrQKc:RTEdc03umMYrBDCKqi-zF50jV0rd1mZX6baZV6ijicU','2026-08-19 01:22:06.245190'),
	('cas49fyfomxr73xpextj3jjz174dubth','.eJyrVkrNLchJTUzJj89MUbIy1kHw8_Jzk4pSlayUAlJTivKVkGSK8nOAws7-zp5-rkH-SrUATE8XYQ:1wotCU:7K2lFmFNipr_19T95YoPhathkTn7Is5EwppS1E6GUEQ','2026-08-12 01:35:14.838806'),
	('coehzw56q2gweug2h6l3ll9xefeko32w','.eJyrVkrNLchJTUzJj89MUbIy00Hw8_Jzk4pSlayUvFPLMvOUkGSK8nOAws6OXq5B_kq1AB6uFsk:1wrQfj:di0vDUM2nEYTkpeBMWEXOXFoO2fbZQH6D-H0arTOAXo','2026-08-19 01:43:55.356634'),
	('dub1sqhqi8tcozunkiygsl6dyjjku4y7','.eJyrVkrNLchJTUzJj89MUbKy0EHw8_Jzk4pSlayUKjJzU_MSlZCkivJzgOIhrs5-ns7-SrUAVIEXoQ:1wsV0O:1q8u2EzogK5TD9-qpNCi0F2gT0ravgiNUwRgyjWkk2I','2026-08-22 00:33:40.553291'),
	('pymc48o4cxc82zbvcezqjldcx0t66764','.eJyrVkrNLchJTUzJj89MUbIy0UHw8_Jzk4pSlayU3IoS85Izi5PzlZBki_JzgFK-rsGuQf5KtQCGsxh5:1wrQIS:vAbPiHPJ1bgwhwmPy_iaJiDgtb5LUZ477Ij-Dpe6c-Q','2026-08-19 01:19:52.207946');

/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;


# Volcado de tabla restaurante_categoria
# ------------------------------------------------------------

DROP TABLE IF EXISTS `restaurante_categoria`;

CREATE TABLE `restaurante_categoria` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

LOCK TABLES `restaurante_categoria` WRITE;
/*!40000 ALTER TABLE `restaurante_categoria` DISABLE KEYS */;

INSERT INTO `restaurante_categoria` (`id`, `nombre`)
VALUES
	(1,'Bebidas'),
	(4,'Cortes de carne'),
	(5,'Ensalada'),
	(7,'Pan'),
	(6,'Pastas'),
	(2,'Postres'),
	(3,'Sopas');

/*!40000 ALTER TABLE `restaurante_categoria` ENABLE KEYS */;
UNLOCK TABLES;


# Volcado de tabla restaurante_comanda
# ------------------------------------------------------------

DROP TABLE IF EXISTS `restaurante_comanda`;

CREATE TABLE `restaurante_comanda` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `estado` varchar(20) NOT NULL,
  `fecha_creacion` datetime(6) NOT NULL,
  `mesero_id` bigint(20) DEFAULT NULL,
  `mesa_id` bigint(20) NOT NULL,
  `metodo_pago` varchar(20) NOT NULL,
  `propina` double NOT NULL,
  `corte_realizado` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `restaurante_comanda_mesero_id_35c92b16_fk_restauran` (`mesero_id`),
  KEY `restaurante_comanda_mesa_id_120558f7_fk_restaurante_mesa_id` (`mesa_id`),
  CONSTRAINT `restaurante_comanda_mesa_id_120558f7_fk_restaurante_mesa_id` FOREIGN KEY (`mesa_id`) REFERENCES `restaurante_mesa` (`id`),
  CONSTRAINT `restaurante_comanda_mesero_id_35c92b16_fk_restauran` FOREIGN KEY (`mesero_id`) REFERENCES `restaurante_empleado` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

LOCK TABLES `restaurante_comanda` WRITE;
/*!40000 ALTER TABLE `restaurante_comanda` DISABLE KEYS */;

INSERT INTO `restaurante_comanda` (`id`, `estado`, `fecha_creacion`, `mesero_id`, `mesa_id`, `metodo_pago`, `propina`, `corte_realizado`)
VALUES
	(1,'PAGADA','2026-07-18 01:40:55.366740',1,1,'EFECTIVO',0,1),
	(2,'PAGADA','2026-07-21 19:10:52.511108',1,2,'EFECTIVO',0,1),
	(3,'PAGADA','2026-07-21 19:10:55.692847',1,3,'EFECTIVO',0,1),
	(4,'PAGADA','2026-07-21 19:10:56.893921',1,4,'EFECTIVO',60,0),
	(5,'PAGADA','2026-07-21 19:10:59.590521',1,5,'TARJETA',0,1),
	(6,'PAGADA','2026-07-22 00:48:56.420748',1,2,'EFECTIVO',0,1),
	(7,'PAGADA','2026-07-22 01:46:45.809350',1,1,'EFECTIVO',0,1),
	(8,'PAGADA','2026-07-25 01:23:59.446455',1,1,'EFECTIVO',0,0),
	(9,'PAGADA','2026-07-25 01:24:02.056162',1,2,'TARJETA',74.5,1),
	(10,'PAGADA','2026-07-25 14:16:17.626575',1,3,'EFECTIVO',48,1),
	(11,'PAGADA','2026-07-25 14:35:37.166547',4,2,'EFECTIVO',0,1),
	(12,'PAGADA','2026-07-25 15:31:51.179316',4,3,'EFECTIVO',16,0),
	(13,'PAGADA','2026-07-29 01:31:41.757881',4,2,'TARJETA',41,0),
	(16,'PAGADA','2026-08-05 01:15:05.937383',4,2,'EFECTIVO',0,0),
	(20,'PAGADA','2026-08-05 01:40:09.893254',1,2,'TARJETA',24,0),
	(21,'PAGADA','2026-08-07 20:45:59.586268',4,2,'EFECTIVO',0,0),
	(22,'PAGADA','2026-08-07 20:53:08.252533',4,2,'EFECTIVO',0,0),
	(23,'LISTA','2026-08-07 21:09:49.785203',4,1,'EFECTIVO',0,0);

/*!40000 ALTER TABLE `restaurante_comanda` ENABLE KEYS */;
UNLOCK TABLES;


# Volcado de tabla restaurante_cortecaja
# ------------------------------------------------------------

DROP TABLE IF EXISTS `restaurante_cortecaja`;

CREATE TABLE `restaurante_cortecaja` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `fecha_corte` datetime(6) NOT NULL,
  `total_efectivo_sistema` double NOT NULL,
  `total_tarjeta_sistema` double NOT NULL,
  `efectivo_declarado` double NOT NULL,
  `diferencia` double NOT NULL,
  `cajero_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `restaurante_cortecaj_cajero_id_42d6ef88_fk_restauran` (`cajero_id`),
  CONSTRAINT `restaurante_cortecaj_cajero_id_42d6ef88_fk_restauran` FOREIGN KEY (`cajero_id`) REFERENCES `restaurante_empleado` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

LOCK TABLES `restaurante_cortecaja` WRITE;
/*!40000 ALTER TABLE `restaurante_cortecaja` DISABLE KEYS */;

INSERT INTO `restaurante_cortecaja` (`id`, `fecha_corte`, `total_efectivo_sistema`, `total_tarjeta_sistema`, `efectivo_declarado`, `diferencia`, `cajero_id`)
VALUES
	(1,'2026-07-28 19:00:47.901192',1568,824.5,1600,32,2);

/*!40000 ALTER TABLE `restaurante_cortecaja` ENABLE KEYS */;
UNLOCK TABLES;


# Volcado de tabla restaurante_detallecomanda
# ------------------------------------------------------------

DROP TABLE IF EXISTS `restaurante_detallecomanda`;

CREATE TABLE `restaurante_detallecomanda` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `cantidad` int(11) NOT NULL,
  `comentarios` varchar(255) DEFAULT NULL,
  `comanda_id` bigint(20) NOT NULL,
  `platillo_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `restaurante_detallec_comanda_id_487a82c0_fk_restauran` (`comanda_id`),
  KEY `restaurante_detallec_platillo_id_15a8ff56_fk_restauran` (`platillo_id`),
  CONSTRAINT `restaurante_detallec_comanda_id_487a82c0_fk_restauran` FOREIGN KEY (`comanda_id`) REFERENCES `restaurante_comanda` (`id`),
  CONSTRAINT `restaurante_detallec_platillo_id_15a8ff56_fk_restauran` FOREIGN KEY (`platillo_id`) REFERENCES `restaurante_platillo` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

LOCK TABLES `restaurante_detallecomanda` WRITE;
/*!40000 ALTER TABLE `restaurante_detallecomanda` DISABLE KEYS */;

INSERT INTO `restaurante_detallecomanda` (`id`, `cantidad`, `comentarios`, `comanda_id`, `platillo_id`)
VALUES
	(1,1,'nada',1,26),
	(3,1,NULL,1,6),
	(4,1,NULL,6,24),
	(5,1,NULL,7,10),
	(8,2,NULL,3,28),
	(9,1,NULL,8,14),
	(12,1,NULL,8,23),
	(14,1,NULL,8,22),
	(17,9,NULL,8,21),
	(18,1,NULL,8,26),
	(20,1,NULL,9,16),
	(21,1,'Termino medio',9,14),
	(22,1,'Sin aguacate y cebolla',9,22),
	(23,1,'En vaso con poco hielo y un popote',9,3),
	(24,1,'Con hielos',9,1),
	(25,1,'Piezas de pollo pequeñas y partidas',9,27),
	(26,1,NULL,10,15),
	(27,1,NULL,10,21),
	(28,1,NULL,10,17),
	(29,1,NULL,10,1),
	(30,1,NULL,10,10),
	(31,1,NULL,4,24),
	(32,1,NULL,4,11),
	(33,1,NULL,4,22),
	(34,1,NULL,4,13),
	(35,1,NULL,4,19),
	(36,1,NULL,4,28),
	(37,1,NULL,11,15),
	(38,1,NULL,11,24),
	(39,1,NULL,11,9),
	(40,1,NULL,11,1),
	(41,1,NULL,11,21),
	(42,1,NULL,11,18),
	(43,1,NULL,11,28),
	(44,1,NULL,5,11),
	(45,1,NULL,12,24),
	(46,1,NULL,12,22),
	(47,1,NULL,13,24),
	(48,1,NULL,13,15),
	(49,1,NULL,13,22),
	(50,1,NULL,13,17),
	(51,1,NULL,16,16),
	(52,1,NULL,16,3),
	(53,1,NULL,16,17),
	(54,2,NULL,8,28),
	(55,1,NULL,20,24),
	(56,1,NULL,21,27),
	(57,1,NULL,22,16),
	(58,1,NULL,22,1),
	(59,1,NULL,22,13),
	(60,1,NULL,23,17),
	(61,1,NULL,23,18);

/*!40000 ALTER TABLE `restaurante_detallecomanda` ENABLE KEYS */;
UNLOCK TABLES;


# Volcado de tabla restaurante_empleado
# ------------------------------------------------------------

DROP TABLE IF EXISTS `restaurante_empleado`;

CREATE TABLE `restaurante_empleado` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `rol` varchar(20) NOT NULL,
  `pin_acceso` varchar(4) NOT NULL,
  `activo` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pin_acceso` (`pin_acceso`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

LOCK TABLES `restaurante_empleado` WRITE;
/*!40000 ALTER TABLE `restaurante_empleado` DISABLE KEYS */;

INSERT INTO `restaurante_empleado` (`id`, `nombre`, `rol`, `pin_acceso`, `activo`)
VALUES
	(1,'Juanito','MESERO','3062',1),
	(2,'Martha','CAJERO','0987',1),
	(3,'Pedro','COCINERO','3063',1),
	(4,'Francisco','MESERO','3061',1),
	(5,'Fatima','COCINERO','3064',1),
	(6,'Kevin','CAJERO','3066',1),
	(7,'edgar','ADMIN','1234',1),
	(8,'ximena','TECNICO','2345',1),
	(10,'Martha','CAJERO','9876',0),
	(11,'Alison','CAJERO','4567',0),
	(12,'Jose','MESERO','3456',0),
	(13,'Alonso','COCINERO','6789',1),
	(14,'Alison','MESERO','8923',0),
	(15,'Mario Bross','ADMIN','8312',0);

/*!40000 ALTER TABLE `restaurante_empleado` ENABLE KEYS */;
UNLOCK TABLES;


# Volcado de tabla restaurante_mesa
# ------------------------------------------------------------

DROP TABLE IF EXISTS `restaurante_mesa`;

CREATE TABLE `restaurante_mesa` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `numero` int(11) NOT NULL,
  `capacidad` int(11) NOT NULL,
  `estado` varchar(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `numero` (`numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

LOCK TABLES `restaurante_mesa` WRITE;
/*!40000 ALTER TABLE `restaurante_mesa` DISABLE KEYS */;

INSERT INTO `restaurante_mesa` (`id`, `numero`, `capacidad`, `estado`)
VALUES
	(1,1,2,'OCUPADA'),
	(2,2,4,'LIBRE'),
	(3,3,4,'LIBRE'),
	(4,4,6,'LIBRE'),
	(5,5,8,'LIBRE');

/*!40000 ALTER TABLE `restaurante_mesa` ENABLE KEYS */;
UNLOCK TABLES;


# Volcado de tabla restaurante_platillo
# ------------------------------------------------------------

DROP TABLE IF EXISTS `restaurante_platillo`;

CREATE TABLE `restaurante_platillo` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` longtext NOT NULL,
  `precio` decimal(8,2) NOT NULL,
  `disponible` tinyint(1) NOT NULL,
  `categoria_id` bigint(20) DEFAULT NULL,
  `stock` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `restaurante_platillo_categoria_id_a4de4c2e_fk_restauran` (`categoria_id`),
  CONSTRAINT `restaurante_platillo_categoria_id_a4de4c2e_fk_restauran` FOREIGN KEY (`categoria_id`) REFERENCES `restaurante_categoria` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

LOCK TABLES `restaurante_platillo` WRITE;
/*!40000 ALTER TABLE `restaurante_platillo` DISABLE KEYS */;

INSERT INTO `restaurante_platillo` (`id`, `nombre`, `descripcion`, `precio`, `disponible`, `categoria_id`, `stock`)
VALUES
	(1,'Agua Natural','Una agua normal, comun y corriente.',25.00,1,1,6),
	(2,'Agua de sabor','Agua artesanas hechas con fruta fresca del campo',30.00,1,1,10),
	(3,'Refresco','Bebida con gas de diferentes sabores',25.00,1,1,15),
	(4,'Bebida alcoholica','Bebida con bajo porcentaje alcohol, pueden ser dulces o solas',50.00,1,1,16),
	(5,'Bebida caliente','En esta categoria entran los tés, cafes, entre otras bebidas calientes.',40.00,1,1,3),
	(6,'Pan 1','Pan con grano',5.00,0,7,0),
	(7,'Pan 2','Pan con trigo',5.00,1,7,1),
	(8,'Pan 3','Pan con grano y trigo',5.00,1,7,3),
	(9,'Pan 4','Pan con algo de grano pero casi sin trigo',5.00,1,7,1),
	(10,'Pan 5','Pan con tantito grano y un chorro de trigo',5.00,1,7,0),
	(11,'Pan 6','Grano y trigo con algo de pan',5.00,1,7,0),
	(12,'Concha','Exquisita pieza de panaderia dulce artesanal',5.00,1,7,7),
	(13,'Arrachera','Servida en fajitas , tacos y acompañada con un poco de guacamole',250.00,1,4,5),
	(14,'Sabana de res','Un filete de res aplanado muy delgado, ideal para milanesas o tapado en queso y salsa',200.00,1,4,0),
	(15,'Cecina','Carne de res curada con sal y secada al aire',220.00,1,4,0),
	(16,'Costilla a la parrilla','Carne firme y jugosa',300.00,1,4,5),
	(17,'Pay de limon','Un delicioso postre hecho a base de limon de campo',30.00,1,2,5),
	(18,'Arroz con leche','Arroz y leche xd',30.00,1,2,7),
	(19,'Flan','Textura suave y cremosa bañado en caramelo liquido brillante.',25.00,1,2,4),
	(20,'Helado','Helado cremoso y dulce en cascara natural.',40.00,1,2,15),
	(21,'Sopa de fideos','Sopa caldosa, sencilla que se sirve caliente (recomendacion como primer tiempo)',40.00,1,3,0),
	(22,'Sopa de Azteca','Sopa hecha a base de tortilla en pedazos, se puede aompañar con crema y frijoles',40.00,1,3,0),
	(23,'Enasalada Cesar','Lleva lechuga orejona, crotones de pan, queso parmesano rallado y un adereso cremoso a base de anchoas, ajo, huevo y limon, y se corona con pechuga de pollo a la parrilla.',100.00,1,5,10),
	(24,'Ensalada griega','Una opcion mediterranea y sin lechuga. Combina cubos de jitomate, pepino, cebolla morada, pimientos verdes, aceitunas negras y bloques de queso feta, todo es sazonado con oregano y aceite de oliva.',120.00,1,5,1),
	(25,'Ensalada Waldorf','Una ensalada dulce y crujiente. Mezcla trozos de manzana, apio, nueces picadas y uvas, todo ligado con una base de mayonesa o yogurt.',115.00,1,5,0),
	(26,'Spagheti a la Bolognese','Hilos de pasta bañados en nuestra tradicional salsa de tomate a la casa, con trozos de carne de res, hierbas aromaticas y un toque de vino tinto. Coronado con queso parmesano rallado.',150.00,1,6,0),
	(27,'Alfredo con pollo','Cintas de pasta plana sumergidas en una cremosa salsa a base de mantequilla avellanada, crema de leche y queso parmesano fundido. Servido con una jugosa pechuga de pollo a la parrila texturizada con pimienta negra.',155.00,1,6,1),
	(28,'Fusilli al pesto','Espirales de pasta que atrapan la fragante salsa verde artesanal, elaborada con hojas frescas de albahaca, piñones tostados, ajo, aceite de oliva extra virgen y una mezcla de quesos pecorino y parmesano',160.00,1,6,0);

/*!40000 ALTER TABLE `restaurante_platillo` ENABLE KEYS */;
UNLOCK TABLES;


# Volcado de tabla restaurante_turno
# ------------------------------------------------------------

DROP TABLE IF EXISTS `restaurante_turno`;

CREATE TABLE `restaurante_turno` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `hora_entrada` datetime(6) NOT NULL,
  `hora_salida` datetime(6) DEFAULT NULL,
  `empleado_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `restaurante_turno_empleado_id_009b9fec_fk_restauran` (`empleado_id`),
  CONSTRAINT `restaurante_turno_empleado_id_009b9fec_fk_restauran` FOREIGN KEY (`empleado_id`) REFERENCES `restaurante_empleado` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

LOCK TABLES `restaurante_turno` WRITE;
/*!40000 ALTER TABLE `restaurante_turno` DISABLE KEYS */;

INSERT INTO `restaurante_turno` (`id`, `hora_entrada`, `hora_salida`, `empleado_id`)
VALUES
	(1,'2026-07-21 19:46:41.126652','2026-07-21 19:59:09.307062',7),
	(2,'2026-07-21 19:59:17.579713','2026-07-21 20:03:01.772887',8),
	(3,'2026-07-21 20:03:05.469107','2026-07-21 20:16:15.732610',7),
	(4,'2026-07-21 20:16:19.633202','2026-07-21 20:16:32.124780',1),
	(5,'2026-07-21 20:16:35.448646','2026-07-21 20:18:54.855245',7),
	(6,'2026-07-21 20:19:01.510244','2026-07-21 20:27:51.568070',3),
	(7,'2026-07-21 20:19:08.558977','2026-07-21 20:47:06.333082',2),
	(8,'2026-07-21 20:19:17.092612','2026-07-21 20:24:43.844005',7),
	(9,'2026-07-21 20:24:47.886713','2026-07-21 20:26:40.237410',1),
	(10,'2026-07-21 20:27:54.994361','2026-07-21 20:28:26.534256',4),
	(11,'2026-07-21 20:29:33.345488','2026-07-21 20:35:21.232236',7),
	(12,'2026-07-21 20:35:24.761673','2026-07-21 20:35:27.216272',1),
	(13,'2026-07-21 20:35:34.978960','2026-07-21 20:36:05.301948',5),
	(14,'2026-07-21 20:36:09.041373','2026-07-21 20:36:18.185037',7),
	(15,'2026-07-21 20:36:21.759889','2026-07-21 20:46:28.170825',1),
	(16,'2026-07-21 20:46:31.544853','2026-07-21 20:46:49.501380',7),
	(17,'2026-07-21 20:46:52.908309','2026-07-21 20:46:54.433954',5),
	(18,'2026-07-21 20:47:10.735448','2026-07-21 20:48:51.646361',7),
	(19,'2026-07-22 00:24:54.220080','2026-07-22 00:25:57.515279',7),
	(20,'2026-07-22 00:26:07.719032','2026-07-22 00:27:55.409858',1),
	(21,'2026-07-22 00:27:58.633712','2026-07-22 00:28:00.767969',3),
	(22,'2026-07-22 00:28:03.913726','2026-07-22 00:28:08.189269',2),
	(23,'2026-07-22 00:48:55.288548','2026-07-22 00:55:05.625342',1),
	(24,'2026-07-22 00:55:08.752545','2026-07-22 01:06:46.663189',7),
	(25,'2026-07-22 01:06:50.175790','2026-07-22 01:21:56.194254',7),
	(26,'2026-07-22 01:22:02.519017','2026-07-22 01:22:26.564663',1),
	(27,'2026-07-22 01:22:31.673748','2026-07-22 01:22:41.946524',3),
	(28,'2026-07-22 01:22:45.233214','2026-07-22 01:22:51.197024',6),
	(29,'2026-07-22 01:23:22.663307','2026-07-22 01:30:31.533241',7),
	(30,'2026-07-22 01:30:34.957258','2026-07-22 01:31:23.457919',1),
	(31,'2026-07-22 01:31:28.248614','2026-07-22 01:31:43.073630',1),
	(32,'2026-07-22 01:31:46.731131','2026-07-22 01:31:56.791773',3),
	(33,'2026-07-22 01:32:04.250127','2026-07-22 01:32:15.040265',2),
	(34,'2026-07-22 01:32:19.599060','2026-07-22 01:46:14.057198',7),
	(35,'2026-07-22 01:46:17.483958','2026-07-25 00:43:40.707811',6),
	(36,'2026-07-22 01:46:25.701226','2026-07-22 01:46:33.373371',1),
	(37,'2026-07-22 01:46:39.291021','2026-07-25 01:00:05.057063',2),
	(38,'2026-07-22 01:46:44.675490','2026-07-22 01:46:55.043240',1),
	(39,'2026-07-22 01:47:04.624585','2026-07-22 01:47:07.478902',3),
	(40,'2026-07-25 00:43:44.320135','2026-07-25 00:56:42.306427',7),
	(41,'2026-07-25 00:56:53.785207','2026-07-25 00:57:27.790133',4),
	(42,'2026-07-25 00:57:31.832221','2026-07-25 00:57:35.562674',5),
	(43,'2026-07-25 00:57:39.353045','2026-07-25 00:57:45.190921',1),
	(44,'2026-07-25 00:57:48.377239','2026-07-25 00:58:10.061034',5),
	(45,'2026-07-25 01:00:10.451483','2026-07-25 01:20:46.173880',8),
	(46,'2026-07-25 01:20:49.589798','2026-07-25 14:15:21.739498',4),
	(47,'2026-07-25 01:20:55.723647','2026-07-25 01:35:36.592328',1),
	(48,'2026-07-25 01:35:40.948436','2026-07-25 01:35:43.096659',2),
	(49,'2026-07-25 01:35:46.454566','2026-07-25 01:46:15.904271',3),
	(50,'2026-07-25 01:46:20.118296','2026-07-25 14:05:16.564053',2),
	(51,'2026-07-25 14:15:25.316647','2026-07-25 14:15:36.726078',3),
	(52,'2026-07-25 14:15:40.751226','2026-07-25 14:15:47.457048',1),
	(53,'2026-07-25 14:15:50.800992','2026-07-25 14:15:58.307014',4),
	(54,'2026-07-25 14:16:02.317838','2026-07-25 14:16:08.257458',3),
	(55,'2026-07-25 14:16:14.194811','2026-07-25 14:16:47.003844',1),
	(56,'2026-07-25 14:16:53.399939','2026-07-25 14:16:59.437669',3),
	(57,'2026-07-25 14:17:04.343058','2026-07-25 14:22:33.237752',4),
	(58,'2026-07-25 14:22:40.558673','2026-07-25 14:22:47.071304',4),
	(59,'2026-07-25 14:22:52.958719','2026-07-25 14:24:59.783714',2),
	(60,'2026-07-25 14:25:08.143116','2026-07-25 14:25:13.899455',2),
	(61,'2026-07-25 14:25:17.443520','2026-07-25 14:25:21.901503',1),
	(62,'2026-07-25 14:25:25.076010','2026-07-25 14:34:33.018016',2),
	(63,'2026-07-25 14:34:37.255568','2026-07-25 14:35:10.201394',4),
	(64,'2026-07-25 14:35:14.974296','2026-07-25 14:35:29.583175',2),
	(65,'2026-07-25 14:35:32.756813','2026-07-25 14:35:54.425127',4),
	(66,'2026-07-25 14:35:57.521399','2026-07-25 14:36:07.946157',3),
	(67,'2026-07-25 14:36:12.672226','2026-07-25 14:36:14.513186',3),
	(68,'2026-07-25 14:36:19.036461','2026-07-25 14:36:21.624069',2),
	(69,'2026-07-25 14:36:27.334461','2026-07-25 14:37:09.412212',7),
	(70,'2026-07-25 14:37:12.786506','2026-07-25 14:37:16.504779',4),
	(71,'2026-07-25 14:37:20.063743','2026-07-25 14:59:45.452720',7),
	(72,'2026-07-25 14:59:48.845654','2026-07-25 15:00:03.717249',4),
	(73,'2026-07-25 15:00:07.092463','2026-07-25 15:00:11.185585',3),
	(74,'2026-07-25 15:00:16.562259','2026-07-25 15:00:23.047573',1),
	(75,'2026-07-25 15:00:26.373832','2026-07-25 15:00:39.179460',6),
	(76,'2026-07-25 15:00:42.974518','2026-07-25 15:00:45.030533',4),
	(77,'2026-07-25 15:00:48.312944','2026-07-25 15:08:11.462702',7),
	(78,'2026-07-25 15:08:14.641230','2026-07-25 15:11:59.725541',6),
	(79,'2026-07-25 15:12:02.978953','2026-07-25 15:12:13.535676',1),
	(80,'2026-07-25 15:12:17.017338','2026-07-25 15:22:43.912630',3),
	(81,'2026-07-25 15:22:47.312184','2026-07-25 15:22:49.445961',7),
	(82,'2026-07-25 15:28:09.666316','2026-07-25 15:31:19.466581',7),
	(83,'2026-07-25 15:31:47.532191','2026-07-25 15:48:23.523145',4),
	(84,'2026-07-25 15:32:17.017200','2026-07-25 15:32:39.186862',3),
	(85,'2026-07-25 15:48:26.952556','2026-07-25 15:53:31.636086',7),
	(86,'2026-07-25 15:53:38.573781','2026-07-28 18:37:21.987990',8),
	(87,'2026-07-28 18:37:25.585297','2026-07-28 18:40:26.151552',7),
	(88,'2026-07-28 18:40:30.291279','2026-07-28 18:40:38.522130',3),
	(89,'2026-07-28 18:40:41.316530','2026-07-28 18:40:45.185565',2),
	(90,'2026-07-28 18:40:51.380568','2026-07-28 23:01:51.818833',8),
	(91,'2026-07-28 18:56:53.628562','2026-07-28 18:57:04.155983',3),
	(92,'2026-07-28 18:57:07.129434','2026-07-28 18:57:22.173870',2),
	(93,'2026-07-28 18:57:28.426348','2026-07-28 18:57:39.687689',4),
	(94,'2026-07-28 18:57:42.351434','2026-07-28 19:00:19.752502',3),
	(95,'2026-07-28 19:00:06.731788','2026-07-28 23:01:49.233991',7),
	(96,'2026-07-28 19:00:22.921110','2026-07-28 19:00:48.013910',2),
	(97,'2026-07-29 00:56:23.397740','2026-07-29 01:24:46.439938',7),
	(98,'2026-07-29 01:26:17.629283','2026-07-29 01:26:41.490087',8),
	(99,'2026-07-29 01:31:23.167303','2026-07-29 01:35:04.468585',3),
	(100,'2026-07-29 01:31:37.187456','2026-07-29 01:32:48.739570',4),
	(101,'2026-07-29 01:31:56.894124','2026-07-29 01:42:30.857591',2),
	(102,'2026-07-29 01:32:55.401394','2026-07-29 01:34:00.116635',7),
	(103,'2026-07-29 01:34:03.522030','2026-07-29 01:34:16.696672',8),
	(104,'2026-07-29 01:34:21.602417','2026-07-29 01:41:52.235742',4),
	(105,'2026-07-29 01:35:14.832587','2026-08-05 01:22:02.346882',3),
	(106,'2026-08-05 00:28:21.969110','2026-08-05 00:32:01.094990',7),
	(107,'2026-08-05 00:35:17.236000','2026-08-05 01:12:25.533074',4),
	(108,'2026-08-05 00:35:25.739494','2026-08-05 00:41:34.409284',7),
	(109,'2026-08-05 00:35:47.084474','2026-08-05 00:48:22.523313',2),
	(110,'2026-08-05 00:41:45.270878','2026-08-05 00:42:16.920035',7),
	(111,'2026-08-05 00:42:23.086853','2026-08-05 00:48:16.058067',8),
	(112,'2026-08-05 00:48:25.460271','2026-08-05 00:57:01.388332',8),
	(113,'2026-08-05 00:57:04.598446','2026-08-05 01:00:57.451541',8),
	(114,'2026-08-05 01:01:00.510941','2026-08-05 01:09:34.924078',1),
	(115,'2026-08-05 01:09:39.387171','2026-08-05 01:11:31.211314',8),
	(116,'2026-08-05 01:12:37.843341','2026-08-05 01:14:19.802172',5),
	(117,'2026-08-05 01:14:38.878179','2026-08-05 01:18:09.249564',7),
	(118,'2026-08-05 01:18:12.389053','2026-08-05 01:32:31.515413',8),
	(119,'2026-08-05 01:19:52.201934','2026-08-05 23:59:59.201934',4),
	(120,'2026-08-05 01:22:06.238429','2026-08-05 01:37:29.136192',3),
	(121,'2026-08-05 01:32:35.090917','2026-08-05 01:33:23.673949',6),
	(122,'2026-08-05 01:37:34.697135','2026-08-05 01:38:46.285173',8),
	(123,'2026-08-05 01:39:26.674308','2026-08-05 01:41:20.782762',1),
	(124,'2026-08-05 01:40:47.074434','2026-08-05 01:42:54.615231',3),
	(125,'2026-08-05 01:41:25.683088','2026-08-05 23:59:59.683088',6),
	(126,'2026-08-05 01:42:59.420741','2026-08-05 01:43:37.515737',3),
	(127,'2026-08-05 01:43:44.783250','2026-08-05 01:43:46.928263',5),
	(128,'2026-08-07 20:45:00.790822','2026-08-07 20:45:03.977798',6),
	(129,'2026-08-07 20:45:23.974571','2026-08-07 20:45:28.927942',8),
	(130,'2026-08-07 20:45:35.997417','2026-08-07 20:45:40.442697',13),
	(131,'2026-08-07 20:45:54.578388','2026-08-07 20:46:15.950094',4),
	(132,'2026-08-07 20:46:18.627689','2026-08-07 20:47:52.436354',6),
	(133,'2026-08-07 20:48:00.775017','2026-08-07 20:52:52.655284',13),
	(134,'2026-08-07 20:52:56.768138','2026-08-07 21:09:41.572789',6),
	(135,'2026-08-07 20:53:04.298538','2026-08-07 20:54:07.071834',4),
	(136,'2026-08-07 20:54:10.082975','2026-08-07 21:00:08.519162',5),
	(137,'2026-08-07 21:00:11.606435','2026-08-07 21:00:46.225391',1),
	(138,'2026-08-07 21:00:49.498799','2026-08-07 21:00:54.813704',3),
	(139,'2026-08-07 21:00:57.926224','2026-08-07 21:01:09.061309',1),
	(140,'2026-08-07 21:09:45.740249','2026-08-07 21:10:01.245611',4),
	(141,'2026-08-07 21:10:04.804490','2026-08-07 21:10:09.081486',5),
	(142,'2026-08-07 21:10:12.420706','2026-08-08 00:19:46.937247',6),
	(143,'2026-08-08 00:19:50.189061','2026-08-08 00:20:47.518464',7),
	(144,'2026-08-08 00:20:52.025460','2026-08-08 00:25:46.878465',4),
	(145,'2026-08-08 00:24:56.263393','2026-08-08 00:25:01.479896',6),
	(146,'2026-08-08 00:25:19.193402','2026-08-08 00:36:32.613975',6),
	(147,'2026-08-08 00:25:49.571559','2026-08-08 00:33:00.965543',7),
	(148,'2026-08-08 00:26:56.883440','2026-08-08 00:27:13.075727',3),
	(149,'2026-08-08 00:33:04.543537','2026-08-08 00:36:14.247248',4),
	(150,'2026-08-08 00:33:09.896035',NULL,7),
	(151,'2026-08-08 00:33:40.549256',NULL,8);

/*!40000 ALTER TABLE `restaurante_turno` ENABLE KEYS */;
UNLOCK TABLES;



/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
