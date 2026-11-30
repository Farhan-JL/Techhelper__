-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: techhelper
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `ai_messages`
--

DROP TABLE IF EXISTS `ai_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ai_messages` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `role` varchar(10) NOT NULL,
  `content` longtext NOT NULL,
  `blocked` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `session_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ai_messages_session_id_ed231df3_fk_ai_sessions_id` (`session_id`),
  CONSTRAINT `ai_messages_session_id_ed231df3_fk_ai_sessions_id` FOREIGN KEY (`session_id`) REFERENCES `ai_sessions` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ai_messages`
--

LOCK TABLES `ai_messages` WRITE;
/*!40000 ALTER TABLE `ai_messages` DISABLE KEYS */;
INSERT INTO `ai_messages` VALUES (1,'user','hi',0,'2026-11-27 03:29:20.470740',1),(2,'model','Hello! How can I help you with your programming or technology questions today?',0,'2026-11-27 03:29:20.470740',1),(3,'user','who are you?',0,'2026-11-27 03:29:31.273337',1),(4,'model','I am TechHelper AI, your programming and technology assistant here on TechHelper. I can help you with writing, debugging, and explaining code, software engineering, databases, networking, AI/ML, and other tech topics. \n\nHow can I help you today?',0,'2026-11-27 03:29:31.273337',1),(5,'user','can you explain producer consumer problem?',0,'2026-11-27 03:29:57.002026',1),(6,'model','The **Producer-Consumer Problem** (also known as the *Bounded-Buffer Problem*) is a classic synchronization problem in computer science. \n\nIt describes two types of processes—**Producers** and **Consumers**—that share a fixed-size storage buffer (like a queue or array) in memory.\n\n---\n\n### The Problem Breakdown\n\n1. **The Producer:** Generates data, puts it into the buffer, and repeats.\n2. **The Consumer:** Removes data from the buffer, processes it, and repeats.\n3. **The Buffer:** A shared memory space with a maximum capacity (bounded size).\n\n#### The Synchronization Challenges:\n* **Buffer Overflow:** The Producer must not try to add data if the buffer is **full**. It must wait until space becomes available.\n* **Buffer Underflow:** The Consumer must not try to remove data if the buffer is **empty**. It must wait until new data arrives.\n* **Race Conditions:** Both the Producer and Consumer might try to access or modify the buffer\'s indexes at the exact same time, which can corrupt the data structure. Access to the buffer must be **mutually exclusive** (only one thread can modify it at a time).\n\n---\n\n### How to Solve It\n\nThe standard solution uses synchronization primitives like **Mutexes** (Mutual Exclusion locks) and **Semaphores** (or condition variables):\n\n1. **Mutex (Lock):** Ensures only one thread accesses the buffer at a time.\n2. **`empty` Semaphore:** Keeps track of the number of empty slots in the buffer (initial value = buffer capacity).\n3. **`full` Semaphore:** Keeps track of the number of filled slots in the buffer (initial value = 0).\n\n---\n\n### Example Implementation (Python)\n\nPython\'s built-in `queue.Queue` module handles all this synchronization automatically under the hood, but using `threading` and `Condition` variables explicitly shows how the mechanism works:\n\n```python\nimport threading\nimport time\nimport random\n\nBUFFER_SIZE = 5\nbuffer = []\n\n# Condition variable manages both the mutex lock and thread notification\ncondition = threading.Condition()\n\ndef producer():\n    while True:\n        item = random.randint(1, 100)\n        \n        with condition:\n            # Wait if the buffer is full\n            while len(buffer) == BUFFER_SIZE:\n                print(\"Buffer FULL. Producer is waiting...\")\n                condition.wait()\n            \n            # Add item to buffer\n            buffer.append(item)\n            print(f\"Produced: {item} | Buffer: {buffer}\")\n            \n            # Notify waiting consumers that an item is available\n            condition.notify_all()\n            \n        time.sleep(random.uniform(0.5, 1.5))\n\ndef consumer():\n    while True:\n        with condition:\n            # Wait if the buffer is empty\n            while len(buffer) == 0:\n                print(\"Buffer EMPTY. Consumer is waiting...\")\n                condition.wait()\n            \n            # Remove item from buffer\n            item = buffer.pop(0)\n            print(f\"Consumed: {item} | Buffer: {buffer}\")\n            \n            # Notify waiting producers that space is available\n            condition.notify_all()\n            \n        time.sleep(random.uniform(0.8, 2.0))\n\n# Create and start threads\nproducer_thread = threading.Thread(target=producer, daemon=True)\nconsumer_thread = threading.Thread(target=consumer, daemon=True)\n\nproducer_thread.start()\nconsumer_thread.start()\n\n# Let it run for 5 seconds for demonstration\ntime.sleep(5)\n```\n\n---\n\n### Real-World Applications\n\nYou encounter this pattern frequently in modern software architecture:\n\n* **Message Queues (RabbitMQ, Apache Kafka):** Decouples services that generate events from services that process them.\n* **Web Servers:** A main thread accepts incoming HTTP requests (Producer) and places them in a queue, while worker threads (Consumers) process those requests.\n* **Audio/Video Streaming:** Data is downloaded into a local buffer (Producer) while your media player reads from that buffer to display frames/audio (Consumer).',0,'2026-11-27 03:29:57.002026',1),(7,'user','Do you know who Farhan Junaed Labib is?',1,'2026-11-27 03:32:38.412411',1),(8,'model','I can only help with **programming and technology**: code, debugging, algorithms, databases, web and app development, DevOps, networking or computer-science concepts.\n\nPlease ask me something tech-related and I\'ll gladly help!',1,'2026-11-27 03:32:38.412411',1),(9,'user','hi',0,'2026-11-27 18:34:37.756389',2),(10,'model','Hello! How can I help you with your programming or tech questions today?',0,'2026-11-27 18:34:37.756389',2),(11,'user','What is C programming',0,'2026-11-27 18:36:22.967300',2),(12,'model','**C** is a powerful, general-purpose procedural programming language created by Dennis Ritchie at Bell Labs in 1972. It is one of the most influential programming languages in computer science.\n\n---\n\n### Key Features of C\n\n1. **Low-Level Access to Memory**: C provides direct access to physical memory via **pointers**, allowing fine-grained control over hardware resources.\n2. **High Efficiency and Speed**: C compiles directly into machine code, making execution extremely fast with minimal runtime overhead.\n3. **Portability**: Code written in C can be compiled and run on almost any computer architecture with minimal modification.\n4. **Procedural Language**: Instructions are executed step-by-step using functions and blocks of code, rather than using Object-Oriented paradigms (like classes in Java or C++).\n\n---\n\n### Why is C Used?\n\nC is primarily used for systems-level development where performance and direct hardware interaction are critical:\n\n* **Operating Systems**: Major parts of Linux, Windows, macOS, Android, and iOS are written in C.\n* **Embedded Systems**: Microcontrollers inside cars, IoT devices, medical devices, and appliances run on C code.\n* **Database Engines**: Databases like MySQL, PostgreSQL, and SQLite rely heavily on C for speed.\n* **Compilers and Runtimes**: Interpreters for modern languages (such as CPython, the standard Python interpreter) are written in C.\n* **Game Engines & Graphics**: Performance-critical libraries and low-level graphics APIs (like OpenGL) use C.\n\n---\n\n### A Simple \"Hello, World!\" in C\n\n```c\n#include <stdio.h> // Includes the Standard Input Output header file\n\nint main() {\n    // printf prints text to the screen\n    printf(\"Hello, World!\\n\");\n    \n    return 0; // Signals that the program executed successfully\n}\n```\n\n### Breakdown of the Code:\n* `#include <stdio.h>`: Tells the compiler to load functions for input/output operations (like `printf`).\n* `int main()`: The main function where execution starts for every C program.\n* `printf(...)`: Outputs formatted text to the terminal.\n* `return 0;`: Ends the program and returns status code `0` to the operating system.\n\n---\n\n### Why Learn C Today?\n\nEven though newer languages exist (like Python, Rust, or Go), learning C gives you a deep understanding of:\n* How computer memory works (Stack vs. Heap, memory allocation).\n* What high-level abstractions in other languages actually do under the hood.\n* How CPUs execute instructions and manage resources.',0,'2026-11-27 18:36:22.967300',2),(13,'user','Why does my Python code raise \'TypeError: list indices must be integers or slices, not str\'?',0,'2026-11-27 18:39:21.888971',3),(14,'model','This error occurs when you try to access an item in a Python **list** using a **string** key (like a dictionary), instead of an integer index or a slice. \n\nIn Python:\n* **Lists** use integer positions (e.g., `my_list[0]`, `my_list[1]`).\n* **Dictionaries** use keys (e.g., `my_dict[\"name\"]`).\n\nHere are the most common causes and how to fix them:\n\n---\n\n### Cause 1: Treating a list like a dictionary\nThis often happens when parsing JSON data (like an API response) that returned a list of items rather than a single object.\n\n```python\n# Problem:\ndata = [{\"name\": \"Alice\"}, {\"name\": \"Bob\"}]\nprint(data[\"name\"])  # TypeError! \'data\' is a list, not a dict.\n\n# Fix: Access the list element first using an integer index:\nprint(data[0][\"name\"])  # Output: Alice\n```\n\n---\n\n### Cause 2: Iterating over list values instead of indices\nIf you iterate directly over the elements of a list, the loop variable holds the *element*, not an index.\n\n```python\n# Problem:\nfruits = [\"apple\", \"banana\", \"cherry\"]\n\nfor fruit in fruits:\n    # \'fruit\' is \"apple\", so fruits[fruit] becomes fruits[\"apple\"] -> TypeError!\n    print(fruits[fruit])\n\n# Fix 1: Just use the item directly\nfor fruit in fruits:\n    print(fruit)\n\n# Fix 2: If you actually need the index, use enumerate()\nfor i, fruit in enumerate(fruits):\n    print(f\"Index {i}: {fruit}\")\n```\n\n---\n\n### Cause 3: Passing a string representation of a number\nIf an index comes from user input or a file, it might be a string (`\"0\"`) instead of an `int` (`0`).\n\n```python\nitems = [\"first\", \"second\", \"third\"]\nidx = \"1\"\n\n# Problem:\nprint(items[idx])  # TypeError!\n\n# Fix: Convert it to an integer\nprint(items[int(idx)])  # Output: second\n```\n\n---\n\n### How to debug your code\nIf you aren\'t sure what variable is causing the issue, inspect its type right before the error line:\n\n```python\nprint(type(your_variable))\n```\nIf it prints `<class \'list\'>`, ensure you are accessing it with numbers (like `[0]`), not strings.',0,'2026-11-27 18:39:21.888971',3);
/*!40000 ALTER TABLE `ai_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ai_sessions`
--

DROP TABLE IF EXISTS `ai_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ai_sessions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `title` varchar(120) NOT NULL,
  `points_charged` int(10) unsigned NOT NULL CHECK (`points_charged` >= 0),
  `status` varchar(10) NOT NULL,
  `close_reason` varchar(20) NOT NULL,
  `tab_token_hash` varchar(64) NOT NULL,
  `message_count` int(10) unsigned NOT NULL CHECK (`message_count` >= 0),
  `busy_since` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `last_seen_at` datetime(6) NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `closed_at` datetime(6) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ai_sessions_user_id_f09b9342_fk_app_users_id` (`user_id`),
  KEY `ai_sessions_status_431a810b` (`status`),
  CONSTRAINT `ai_sessions_user_id_f09b9342_fk_app_users_id` FOREIGN KEY (`user_id`) REFERENCES `app_users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ai_sessions`
--

LOCK TABLES `ai_sessions` WRITE;
/*!40000 ALTER TABLE `ai_sessions` DISABLE KEYS */;
INSERT INTO `ai_sessions` VALUES (1,'hi',300,'closed','tab_closed','cc7651d19164fcb1721970d72434627c7933bee6d037d50d541d8681aefede2d',8,NULL,'2026-11-27 03:29:06.606888','2026-11-27 03:35:55.714816','2026-11-27 03:36:24.364238','2026-11-27 03:40:33.346351',4),(2,'hi',300,'closed','tab_closed','91ddc3c9ccf9a17202d8b065fe739c4fc21760b89dbc1747ca4df00e07d92333',4,NULL,'2026-11-27 18:33:54.613898','2026-11-27 18:37:24.677140','2026-11-27 18:38:03.555165','2026-11-27 18:38:44.172345',4),(3,'Why does my Python code raise \'TypeError: list indices must be integers or slice',300,'closed','logout','1b20bdb0f9b616ba47bcd840af24a542fba6831c26d3cda24b89d10f17604b46',2,NULL,'2026-11-27 18:39:12.316659','2026-11-27 18:39:21.918925','2026-11-27 18:39:59.322501','2026-11-27 18:39:59.322501',4);
/*!40000 ALTER TABLE `ai_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_users`
--

DROP TABLE IF EXISTS `app_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `app_users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `firstName` varchar(20) NOT NULL,
  `lastName` varchar(20) NOT NULL,
  `phoneNumber` varchar(15) NOT NULL,
  `expert` varchar(50) NOT NULL,
  `point` varchar(5) NOT NULL,
  `email` varchar(50) NOT NULL,
  `username` varchar(30) NOT NULL,
  `password` varchar(1024) NOT NULL,
  `image` varchar(100) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_users`
--

LOCK TABLES `app_users` WRITE;
/*!40000 ALTER TABLE `app_users` DISABLE KEYS */;
INSERT INTO `app_users` VALUES (4,'Tasnia tasnim','Rupoma','01711111111','Django','700','demo1@gmail.com','demo1','pbkdf2_sha256$1500000$iz1l5l6bdODwO5LIYH51yj$l9QyRc7WA1BfZ4Uwq9/AIsDVvQxFgkLHfqaKm54BDOE=','','2026-11-24 16:09:29.023748'),(5,'ALx','Developer','01722222222','Flutter','150','demo2@gmail.com','demo2','pbkdf2_sha256$1500000$AWjsEOXQcoPDx86aqDdsaJ$0qKIEMFFSvkbicz/ktbY8nPQjae0RNDlw1G0v9D5Ukg=','','2026-11-24 16:09:30.304716'),(6,'Bob','Smith','01733333333','Python','100','demo3@gmail.com','demo3','pbkdf2_sha256$1500000$k6RyNnzX09NEVReDqRKCid$Zuu3qVG5MEnebEGmJgI5rDaYFiKT4u7aR+Hl4hnFmRM=','','2026-11-24 16:09:31.490671');
/*!40000 ALTER TABLE `app_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add bkash payment',1,'add_bkashpayment'),(2,'Can change bkash payment',1,'change_bkashpayment'),(3,'Can delete bkash payment',1,'delete_bkashpayment'),(4,'Can view bkash payment',1,'view_bkashpayment'),(5,'Can add qstn cmnt',2,'add_qstncmnt'),(6,'Can change qstn cmnt',2,'change_qstncmnt'),(7,'Can delete qstn cmnt',2,'delete_qstncmnt'),(8,'Can view qstn cmnt',2,'view_qstncmnt'),(9,'Can add user contact',3,'add_usercontact'),(10,'Can change user contact',3,'change_usercontact'),(11,'Can delete user contact',3,'delete_usercontact'),(12,'Can view user contact',3,'view_usercontact'),(13,'Can add user internships',4,'add_userinternships'),(14,'Can change user internships',4,'change_userinternships'),(15,'Can delete user internships',4,'delete_userinternships'),(16,'Can view user internships',4,'view_userinternships'),(17,'Can add user jobs',5,'add_userjobs'),(18,'Can change user jobs',5,'change_userjobs'),(19,'Can delete user jobs',5,'delete_userjobs'),(20,'Can view user jobs',5,'view_userjobs'),(21,'Can add user question',6,'add_userquestion'),(22,'Can change user question',6,'change_userquestion'),(23,'Can delete user question',6,'delete_userquestion'),(24,'Can view user question',6,'view_userquestion'),(25,'Can add user register',8,'add_userregister'),(26,'Can change user register',8,'change_userregister'),(27,'Can delete user register',8,'delete_userregister'),(28,'Can view user register',8,'view_userregister'),(29,'Can add profile',7,'add_profile'),(30,'Can change profile',7,'change_profile'),(31,'Can delete profile',7,'delete_profile'),(32,'Can view profile',7,'view_profile'),(33,'Can add log entry',9,'add_logentry'),(34,'Can change log entry',9,'change_logentry'),(35,'Can delete log entry',9,'delete_logentry'),(36,'Can view log entry',9,'view_logentry'),(37,'Can add permission',11,'add_permission'),(38,'Can change permission',11,'change_permission'),(39,'Can delete permission',11,'delete_permission'),(40,'Can view permission',11,'view_permission'),(41,'Can add group',10,'add_group'),(42,'Can change group',10,'change_group'),(43,'Can delete group',10,'delete_group'),(44,'Can view group',10,'view_group'),(45,'Can add user',12,'add_user'),(46,'Can change user',12,'change_user'),(47,'Can delete user',12,'delete_user'),(48,'Can view user',12,'view_user'),(49,'Can add content type',13,'add_contenttype'),(50,'Can change content type',13,'change_contenttype'),(51,'Can delete content type',13,'delete_contenttype'),(52,'Can view content type',13,'view_contenttype'),(53,'Can add session',14,'add_session'),(54,'Can change session',14,'change_session'),(55,'Can delete session',14,'delete_session'),(56,'Can view session',14,'view_session'),(57,'Can add note download',16,'add_notedownload'),(58,'Can change note download',16,'change_notedownload'),(59,'Can delete note download',16,'delete_notedownload'),(60,'Can view note download',16,'view_notedownload'),(61,'Can add note',15,'add_note'),(62,'Can change note',15,'change_note'),(63,'Can delete note',15,'delete_note'),(64,'Can view note',15,'view_note'),(65,'Can add AI message',17,'add_aimessage'),(66,'Can change AI message',17,'change_aimessage'),(67,'Can delete AI message',17,'delete_aimessage'),(68,'Can view AI message',17,'view_aimessage'),(69,'Can add AI session',18,'add_aisession'),(70,'Can change AI session',18,'change_aisession'),(71,'Can delete AI session',18,'delete_aisession'),(72,'Can view AI session',18,'view_aisession');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$1500000$e06FBktVDuNcrNNG8j6TUS$/y7iSE82/Ah2fLpoxh9AP1V2IItXpSbx4s5nmZF7T04=','2026-11-27 03:39:31.358357',1,'admin','','','admin@example.com',1,1,'2026-11-27 03:38:35.526310');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bkash_payment`
--

DROP TABLE IF EXISTS `bkash_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bkash_payment` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `username` varchar(20) NOT NULL,
  `email` varchar(50) NOT NULL,
  `bkashNumber` varchar(20) NOT NULL,
  `bkashTransaction` varchar(512) NOT NULL,
  `point` varchar(10) NOT NULL,
  `status` varchar(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bkash_payment`
--

LOCK TABLES `bkash_payment` WRITE;
/*!40000 ALTER TABLE `bkash_payment` DISABLE KEYS */;
INSERT INTO `bkash_payment` VALUES (1,'Tasnia tasnim Rupoma','demo1','demo1@gmail.com','sad','sdfsdfsd','100','Pending','2026-11-24 16:15:56.676959'),(2,'Tasnia tasnim Rupoma','demo1','demo1@gmail.com','sad','sdfsdfsd','100','Pending','2026-11-24 16:16:07.704140');
/*!40000 ALTER TABLE `bkash_payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (7,'accounts','profile'),(8,'accounts','userregister'),(9,'admin','logentry'),(17,'askai','aimessage'),(18,'askai','aisession'),(10,'auth','group'),(11,'auth','permission'),(12,'auth','user'),(13,'contenttypes','contenttype'),(1,'home','bkashpayment'),(2,'home','qstncmnt'),(3,'home','usercontact'),(4,'home','userinternships'),(5,'home','userjobs'),(6,'home','userquestion'),(15,'notes','note'),(16,'notes','notedownload'),(14,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'accounts','0001_initial','2026-11-27 18:23:24.365226'),(2,'contenttypes','0001_initial','2026-11-27 18:23:24.404440'),(3,'auth','0001_initial','2026-11-27 18:23:25.112196'),(4,'admin','0001_initial','2026-11-27 18:23:25.291176'),(5,'admin','0002_logentry_remove_auto_add','2026-11-27 18:23:25.313229'),(6,'admin','0003_logentry_add_action_flag_choices','2026-11-27 18:23:25.324927'),(7,'askai','0001_initial','2026-11-27 18:23:25.522645'),(8,'contenttypes','0002_remove_content_type_name','2026-11-27 18:23:25.651364'),(9,'auth','0002_alter_permission_name_max_length','2026-11-27 18:23:25.751671'),(10,'auth','0003_alter_user_email_max_length','2026-11-27 18:23:25.778170'),(11,'auth','0004_alter_user_username_opts','2026-11-27 18:23:25.795124'),(12,'auth','0005_alter_user_last_login_null','2026-11-27 18:23:25.903328'),(13,'auth','0006_require_contenttypes_0002','2026-11-27 18:23:25.913711'),(14,'auth','0007_alter_validators_add_error_messages','2026-11-27 18:23:25.946864'),(15,'auth','0008_alter_user_username_max_length','2026-11-27 18:23:25.980583'),(16,'auth','0009_alter_user_last_name_max_length','2026-11-27 18:23:26.024039'),(17,'auth','0010_alter_group_name_max_length','2026-11-27 18:23:26.062734'),(18,'auth','0011_update_proxy_permissions','2026-11-27 18:23:26.109042'),(19,'auth','0012_alter_user_first_name_max_length','2026-11-27 18:23:26.156291'),(20,'home','0001_initial','2026-11-27 18:23:26.303386'),(21,'notes','0001_initial','2026-11-27 18:23:26.712485'),(22,'notes','0002_note_course_code','2026-11-27 18:23:26.774031'),(23,'notes','0003_course_code_required','2026-11-27 18:23:26.791113'),(24,'sessions','0001_initial','2026-11-27 18:23:26.841646'),(25,'accounts','0002_alter_userregister_expert','2026-11-27 18:41:37.266840');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('5kgp8bu7e398ypojp3ybv58k21dpl101','e30:1xVnTL:ubCrG-JVn3CGUJQ4C6iK0vn0zzNFrwHpknZxXwA-a_E','2026-12-08 10:09:59.877562'),('6tomgn3gv9yf78dga17tehh60vjgpw8v','eyJlbWFpbCI6ImRlbW8xQGdtYWlsLmNvbSJ9:1xX0r4:-qrm4byg7csYblUL8PO1R1JrE-gCo_W38k2auVW9TTU','2026-12-11 18:39:30.777491'),('73bqsm22yfaj3jirnu4f8s1wi2m4zgqu','eyJlbWFpbCI6InJ1cG9tYUB0ZWNoaGVscGVyLmNvbSJ9:1xVnOn:X6koXo6njG43XS46vYjJONrjE-5KjsuI9rExQv_y4PU','2026-12-08 10:05:17.522894'),('e8pv3xivr0hrlt7d2rpetencf9hocshf','e30:1xVndv:rup6uMnOuJkLjTcNAsHYK7qMHcyknJhLpc8buLQchk0','2026-12-08 10:20:55.316818'),('i613k823uh6mo88c694v6ejsis9vfg9z','eyJlbWFpbCI6ImRlbW8xQGdtYWlsLmNvbSJ9:1xX0hO:m6Wit5Fre5CCy6-IcT4e-jGBUAxtgnPzm8zspMOF7Ns','2026-12-11 18:29:30.948624'),('lidqutack3ecpk7fbu26vg1ou4f6ta6u','.eJxVjLkOwyAQRP-FOkKACUeqyH2-wdpl8ZHYIPmoovx7QHLjcmbevC-LC0wzezCKS5bPoSYe8sJurINjH7tji2s3USHktUMIn5jqQG9IQy6vtK8T8orwc934K1Oc25O9CEbYxqoFNMI51atGe2etwx5jIC8EgnFSS4NCe6PuBr00VnhHTdOTVtYXXhD7_QHn9z8d:1xWmo7:VQH_KzgilH5ZHZEFLDBdvLh-gYkqDu7JemPCo20bUAM','2026-12-11 03:39:31.373469'),('maxfrsro7xsnmhzohr7o7ku92ja86k8g','eyJlbWFpbCI6ImRlbW8yQGdtYWlsLmNvbSJ9:1xWf3Z:B6JdlmmmylYji8lhr5wHuMVlB8pdEGU2GDiyxB4Z6Qk','2026-12-10 19:22:57.973958'),('p9x2oqjbhs5bah0c59lxbxs83bnu9hma','e30:1xX0rX:Y73_orS5mw_rv2mXA-kxgmBt_zoEIP4tdKsdE30mI3Y','2026-12-11 18:39:59.327289'),('sot4dhv2gqocwhv90788dlvps4paolcz','eyJlbWFpbCI6ImRlbW8xQGdtYWlsLmNvbSJ9:1xX0qh:9rXhy6j-ka0kLNRERNQTJHU50pDzSw-PTc9uOvr4Fgg','2026-12-11 18:39:07.680607');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notes_downloads`
--

DROP TABLE IF EXISTS `notes_downloads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notes_downloads` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `points_charged` int(10) unsigned NOT NULL CHECK (`points_charged` >= 0),
  `created_at` datetime(6) NOT NULL,
  `note_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_note_download` (`note_id`,`user_id`),
  KEY `notes_downloads_user_id_7d8f954d_fk_app_users_id` (`user_id`),
  CONSTRAINT `notes_downloads_note_id_0af97601_fk_user_notes_id` FOREIGN KEY (`note_id`) REFERENCES `user_notes` (`id`),
  CONSTRAINT `notes_downloads_user_id_7d8f954d_fk_app_users_id` FOREIGN KEY (`user_id`) REFERENCES `app_users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notes_downloads`
--

LOCK TABLES `notes_downloads` WRITE;
/*!40000 ALTER TABLE `notes_downloads` DISABLE KEYS */;
INSERT INTO `notes_downloads` VALUES (1,200,'2026-11-26 19:24:39.101059',1,5);
/*!40000 ALTER TABLE `notes_downloads` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `profile_tokens`
--

DROP TABLE IF EXISTS `profile_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `profile_tokens` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `forget_password_token` varchar(100) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `profile_tokens_user_id_daa026a7_fk_app_users_id` FOREIGN KEY (`user_id`) REFERENCES `app_users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `profile_tokens`
--

LOCK TABLES `profile_tokens` WRITE;
/*!40000 ALTER TABLE `profile_tokens` DISABLE KEYS */;
INSERT INTO `profile_tokens` VALUES (4,'token1','2026-11-24 10:09:29.255295',4),(5,'token2','2026-11-24 10:09:30.389876',5),(6,'token3','2026-11-24 10:09:31.682031',6);
/*!40000 ALTER TABLE `profile_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `questions_comments`
--

DROP TABLE IF EXISTS `questions_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `questions_comments` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `publisherId` varchar(20) NOT NULL,
  `publisherName` varchar(50) NOT NULL,
  `qstnId` varchar(20) NOT NULL,
  `cmnt` varchar(3072) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `questions_comments`
--

LOCK TABLES `questions_comments` WRITE;
/*!40000 ALTER TABLE `questions_comments` DISABLE KEYS */;
INSERT INTO `questions_comments` VALUES (2,'6','Bob Smith','4','You can use select_related() for foreign keys to perform a single SQL JOIN. For SQLite, this executes in a single fast query!','2026-11-24 16:09:31.925468'),(3,'4','Tasnia tasnim Rupoma','5','ListWheelScrollView.useDelegate(\r\n  itemExtent: 75,\r\n  controller: _scrollController,\r\n  physics: const FixedExtentScrollPhysics(),\r\n  onSelectedItemChanged: (index) => print(\"Selected: $index\"),\r\n  childDelegate: ListWheelChildLoopingListDelegate(\r\n    children: List.generate(10, (index) => Card(child: Text(\"Item $index\"))),\r\n  ),\r\n);','2026-11-24 16:14:29.752422'),(4,'4','Tasnia tasnim Rupoma','5','ListWheelScrollView.useDelegate(\r\n  itemExtent: 75,\r\n  controller: _scrollController,\r\n  physics: const FixedExtentScrollPhysics(),\r\n  onSelectedItemChanged: (index) => print(\"Selected: $index\"),\r\n  childDelegate: ListWheelChildLoopingListDelegate(\r\n    children: List.generate(10, (index) => Card(child: Text(\"Item $index\"))),\r\n  ),\r\n);','2026-11-24 16:14:32.866931');
/*!40000 ALTER TABLE `questions_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_notes`
--

DROP TABLE IF EXISTS `user_notes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_notes` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `title` varchar(120) NOT NULL,
  `subject` varchar(30) NOT NULL,
  `tags` varchar(200) NOT NULL,
  `description` longtext NOT NULL,
  `file` varchar(255) NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `file_ext` varchar(10) NOT NULL,
  `file_size` int(10) unsigned NOT NULL CHECK (`file_size` >= 0),
  `file_hash` varchar(64) NOT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `page_count` int(10) unsigned DEFAULT NULL CHECK (`page_count` >= 0),
  `download_count` int(10) unsigned NOT NULL CHECK (`download_count` >= 0),
  `created_at` datetime(6) NOT NULL,
  `uploader_id` bigint(20) NOT NULL,
  `course_code` varchar(14) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `file_hash` (`file_hash`),
  KEY `user_notes_uploader_id_b7d82566_fk_app_users_id` (`uploader_id`),
  KEY `user_notes_course_code_27487228` (`course_code`),
  CONSTRAINT `user_notes_uploader_id_b7d82566_fk_app_users_id` FOREIGN KEY (`uploader_id`) REFERENCES `app_users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_notes`
--

LOCK TABLES `user_notes` WRITE;
/*!40000 ALTER TABLE `user_notes` DISABLE KEYS */;
INSERT INTO `user_notes` VALUES (1,'CSE251 Report','Other','CSE251','CSE251 5V Charger Project Report','files/2026/11/68759a9dd59b42a699c57ea0b165ed81.pdf','CSE251_Report.pdf','pdf',1010507,'4337d85c1f73d9d4f70274cf95eee51c6a2e1f4d5150b9163b734d70e3f502be','thumbs/dd541e3924fc4da682319ad0a9b55e8d.jpg',15,1,'2026-11-26 19:15:34.310054',4,''),(2,'CSE325 Ch2 Scenario Cheatsheet','Other','OS, Operating System','Operating System course note','files/2026/11/e78f7968c8c24a6e96fb34bbdff834ad.pdf','CSE325_Ch2_Scenario_Cheatsheet.pdf','pdf',106188,'e8a3e24b7fea1cb3ec12372894ac06d1b687c2946132f02161b675d7bf06c156','thumbs/fdcf7347e915442e839e721fbd1759a1.jpg',5,0,'2026-11-26 19:24:24.403399',5,'CSE325');
/*!40000 ALTER TABLE `user_notes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users_contacts`
--

DROP TABLE IF EXISTS `users_contacts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users_contacts` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `messengerId` varchar(10) NOT NULL,
  `messengerUsername` varchar(30) NOT NULL,
  `messengerEmail` varchar(50) NOT NULL,
  `messengerPhoneNumber` varchar(15) NOT NULL,
  `message` varchar(3072) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users_contacts`
--

LOCK TABLES `users_contacts` WRITE;
/*!40000 ALTER TABLE `users_contacts` DISABLE KEYS */;
/*!40000 ALTER TABLE `users_contacts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users_internships`
--

DROP TABLE IF EXISTS `users_internships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users_internships` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `publisherId` varchar(15) NOT NULL,
  `publisherName` varchar(50) NOT NULL,
  `internshipTitle` varchar(20) NOT NULL,
  `companyName` varchar(30) NOT NULL,
  `description` varchar(3072) NOT NULL,
  `internshipType` varchar(15) NOT NULL,
  `paymentStatus` varchar(15) NOT NULL,
  `workPlace` varchar(15) NOT NULL,
  `minSalary` varchar(15) NOT NULL,
  `maxSalary` varchar(15) NOT NULL,
  `applyLink` varchar(100) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users_internships`
--

LOCK TABLES `users_internships` WRITE;
/*!40000 ALTER TABLE `users_internships` DISABLE KEYS */;
/*!40000 ALTER TABLE `users_internships` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users_jobs`
--

DROP TABLE IF EXISTS `users_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users_jobs` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `publisherId` varchar(15) NOT NULL,
  `publisherName` varchar(50) NOT NULL,
  `jobTitle` varchar(20) NOT NULL,
  `companyName` varchar(30) NOT NULL,
  `description` varchar(3072) NOT NULL,
  `jobType` varchar(15) NOT NULL,
  `paymentStatus` varchar(15) NOT NULL,
  `workPlace` varchar(15) NOT NULL,
  `minSalary` varchar(15) NOT NULL,
  `maxSalary` varchar(15) NOT NULL,
  `applyLink` varchar(100) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users_jobs`
--

LOCK TABLES `users_jobs` WRITE;
/*!40000 ALTER TABLE `users_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `users_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users_questions`
--

DROP TABLE IF EXISTS `users_questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users_questions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `publisherId` varchar(20) NOT NULL,
  `publisherName` varchar(50) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(3072) NOT NULL,
  `type` varchar(15) NOT NULL,
  `code` varchar(3072) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users_questions`
--

LOCK TABLES `users_questions` WRITE;
/*!40000 ALTER TABLE `users_questions` DISABLE KEYS */;
INSERT INTO `users_questions` VALUES (4,'4','Tasnia tasnim Rupoma','How to optimize SQLite database queries with Django ORM select_related','In my Django application, I want to fetch questions along with publisher user profile information without triggering N+1 duplicate database queries. How can I optimize this in SQLite?','Django','# Django query optimization:\nquestions = UserQuestion.objects.select_related(\"publisher\").order_by(\"-id\")\nfor q in questions:\n    print(q.title)','2026-11-24 16:09:31.755337'),(5,'5','ALx Developer','Flutter ListWheelScrollView auto-scrolling loop widget','How to programmatically auto-scroll an infinite looping ListWheelScrollView in Flutter for 5 seconds upon button press?','Flutter','ListWheelScrollView.useDelegate(\n  itemExtent: 75,\n  controller: _scrollController,\n  physics: const FixedExtentScrollPhysics(),\n  onSelectedItemChanged: (index) => print(\"Selected: $index\"),\n  childDelegate: ListWheelChildLoopingListDelegate(\n    children: List.generate(10, (index) => Card(child: Text(\"Item $index\"))),\n  ),\n);','2026-11-24 16:09:31.840969');
/*!40000 ALTER TABLE `users_questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'techhelper'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-28  0:41:39
