/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: Categories
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `Categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `title` (`title`)
) ENGINE = InnoDB AUTO_INCREMENT = 8 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: Comments
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `Comments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `content` text COLLATE utf8mb4_unicode_ci,
  `rating` bigint NOT NULL DEFAULT '0',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `userId` int DEFAULT NULL,
  `commentId` int DEFAULT NULL,
  `postId` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `userId` (`userId`),
  KEY `commentId` (`commentId`),
  KEY `postId` (`postId`),
  CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `Users` (`id`) ON DELETE
  SET
  NULL ON UPDATE CASCADE,
  CONSTRAINT `comments_ibfk_2` FOREIGN KEY (`commentId`) REFERENCES `Comments` (`id`) ON DELETE
  SET
  NULL ON UPDATE CASCADE,
  CONSTRAINT `comments_ibfk_3` FOREIGN KEY (`postId`) REFERENCES `Posts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 45 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: favorites
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `favorites` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `post_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `post_id` (`post_id`),
  CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `favorites_ibfk_2` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: FavouritePosts
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `FavouritePosts` (
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `PostId` int NOT NULL,
  `UserId` int NOT NULL,
  PRIMARY KEY (`PostId`, `UserId`),
  KEY `UserId` (`UserId`),
  CONSTRAINT `favouriteposts_ibfk_1` FOREIGN KEY (`PostId`) REFERENCES `Posts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `favouriteposts_ibfk_2` FOREIGN KEY (`UserId`) REFERENCES `Users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: likes
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `likes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `author_id` int DEFAULT NULL,
  `post_id` int DEFAULT NULL,
  `comment_id` int DEFAULT NULL,
  `type` enum('like', 'dislike') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `publish_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `author_id` (`author_id`),
  KEY `post_id` (`post_id`),
  KEY `comment_id` (`comment_id`),
  CONSTRAINT `likes_ibfk_1` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`),
  CONSTRAINT `likes_ibfk_2` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `likes_ibfk_3` FOREIGN KEY (`comment_id`) REFERENCES `comments` (`id`) ON DELETE CASCADE
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: Marks
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `Marks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` enum('like', 'dislike') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'like',
  `markableType` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `userId` int DEFAULT NULL,
  `markableId` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `userId` (`userId`),
  CONSTRAINT `marks_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `Users` (`id`) ON DELETE
  SET
  NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 43 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: password_resets
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `password_resets` (
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  PRIMARY KEY (`email`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `password_resets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: post_categories
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `post_categories` (
  `post_id` int NOT NULL,
  `category_id` int NOT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`post_id`, `category_id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `post_categories_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`),
  CONSTRAINT `post_categories_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: PostCategories
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `PostCategories` (
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `PostId` int NOT NULL,
  `CategoryId` int NOT NULL,
  PRIMARY KEY (`PostId`, `CategoryId`),
  KEY `CategoryId` (`CategoryId`),
  CONSTRAINT `postcategories_ibfk_1` FOREIGN KEY (`PostId`) REFERENCES `Posts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `postcategories_ibfk_2` FOREIGN KEY (`CategoryId`) REFERENCES `Categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: Posts
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `Posts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `rating` bigint NOT NULL DEFAULT '0',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `userId` int DEFAULT NULL,
  `lockId` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `userId` (`userId`),
  KEY `lockId` (`lockId`),
  CONSTRAINT `posts_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `Users` (`id`) ON DELETE
  SET
  NULL ON UPDATE CASCADE,
  CONSTRAINT `posts_ibfk_2` FOREIGN KEY (`lockId`) REFERENCES `Tokens` (`id`) ON DELETE
  SET
  NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 30 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: SequelizeMeta
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `SequelizeMeta` (
  `name` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  PRIMARY KEY (`name`),
  UNIQUE KEY `name` (`name`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb3 COLLATE = utf8mb3_unicode_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: Tokens
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `Tokens` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` enum('verify', 'pswReset', 'session', 'delete', 'lock') COLLATE utf8mb4_unicode_ci NOT NULL,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `expiredAt` datetime DEFAULT '2025-10-21 14:33:28',
  `redirectUrl` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `userId` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `userId` (`userId`),
  CONSTRAINT `tokens_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `Users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 223 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: users
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `login` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fullName` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'John Doe',
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `verified` tinyint(1) DEFAULT '0',
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'uploads/avatars/default.jpg',
  `rating` bigint NOT NULL DEFAULT '0',
  `role` enum('admin', 'user') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `emailVerified` tinyint(1) NOT NULL DEFAULT '1',
  `profilePicture` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `login` (`login`),
  UNIQUE KEY `email` (`email`)
) ENGINE = InnoDB AUTO_INCREMENT = 48 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: Categories
# ------------------------------------------------------------

INSERT INTO
  `Categories` (`id`, `title`, `content`)
VALUES
  (7, 'ByeByeByeBye', 'ByeByeByeByeByeByeByeBye');

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: Comments
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: favorites
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: FavouritePosts
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: likes
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: Marks
# ------------------------------------------------------------

INSERT INTO
  `Marks` (
    `id`,
    `type`,
    `markableType`,
    `createdAt`,
    `updatedAt`,
    `userId`,
    `markableId`
  )
VALUES
  (
    22,
    'like',
    'comment',
    '2025-10-26 00:44:02',
    '2025-10-26 00:44:02',
    41,
    1
  );
INSERT INTO
  `Marks` (
    `id`,
    `type`,
    `markableType`,
    `createdAt`,
    `updatedAt`,
    `userId`,
    `markableId`
  )
VALUES
  (
    23,
    'like',
    'comment',
    '2025-10-26 00:44:27',
    '2025-10-26 00:44:27',
    41,
    2
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: password_resets
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: post_categories
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: PostCategories
# ------------------------------------------------------------

INSERT INTO
  `PostCategories` (`createdAt`, `updatedAt`, `PostId`, `CategoryId`)
VALUES
  ('2025-10-27 00:01:35', '2025-10-27 00:01:35', 27, 7);
INSERT INTO
  `PostCategories` (`createdAt`, `updatedAt`, `PostId`, `CategoryId`)
VALUES
  ('2025-10-27 00:03:57', '2025-10-27 00:03:57', 28, 7);
INSERT INTO
  `PostCategories` (`createdAt`, `updatedAt`, `PostId`, `CategoryId`)
VALUES
  ('2025-10-27 00:03:58', '2025-10-27 00:03:58', 29, 7);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: Posts
# ------------------------------------------------------------

INSERT INTO
  `Posts` (
    `id`,
    `title`,
    `content`,
    `rating`,
    `createdAt`,
    `updatedAt`,
    `userId`,
    `lockId`
  )
VALUES
  (
    27,
    '111111111111111111',
    '111111111111111111',
    0,
    '2025-10-27 00:01:35',
    '2025-10-27 00:01:35',
    41,
    NULL
  );
INSERT INTO
  `Posts` (
    `id`,
    `title`,
    `content`,
    `rating`,
    `createdAt`,
    `updatedAt`,
    `userId`,
    `lockId`
  )
VALUES
  (
    28,
    '111111111111111111',
    '111111111111111111',
    0,
    '2025-10-27 00:03:57',
    '2025-10-27 00:03:57',
    41,
    NULL
  );
INSERT INTO
  `Posts` (
    `id`,
    `title`,
    `content`,
    `rating`,
    `createdAt`,
    `updatedAt`,
    `userId`,
    `lockId`
  )
VALUES
  (
    29,
    '111111111111111111',
    '111111111111111111',
    0,
    '2025-10-27 00:03:58',
    '2025-10-27 00:03:58',
    41,
    NULL
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: SequelizeMeta
# ------------------------------------------------------------

INSERT INTO
  `SequelizeMeta` (`name`)
VALUES
  ('20241009110706-create-users-table.js');
INSERT INTO
  `SequelizeMeta` (`name`)
VALUES
  ('20241009113613-create-categories-table.js');
INSERT INTO
  `SequelizeMeta` (`name`)
VALUES
  ('20241009113613-create-posts-table.js');
INSERT INTO
  `SequelizeMeta` (`name`)
VALUES
  ('20241009113623-create-comments-table.js');
INSERT INTO
  `SequelizeMeta` (`name`)
VALUES
  ('20241009113632-create-likes-table.js');
INSERT INTO
  `SequelizeMeta` (`name`)
VALUES
  ('20241009113654-create-postcategories-table.js');
INSERT INTO
  `SequelizeMeta` (`name`)
VALUES
  ('20241009113710-create-passwordresets-table.js');
INSERT INTO
  `SequelizeMeta` (`name`)
VALUES
  ('20241009113713-create-favorites-table.js');
INSERT INTO
  `SequelizeMeta` (`name`)
VALUES
  ('20251022220903-align-users-camelcase.js');

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: Tokens
# ------------------------------------------------------------

INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    26,
    'session',
    '3698235e-b903-419f-ae87-48bb22aea4d4',
    '2025-10-25 14:27:38',
    NULL,
    '2025-10-24 14:28:16',
    '2025-10-24 14:28:16',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    27,
    'session',
    '76b85830-f070-4ace-8406-e4da4f208e35',
    '2025-10-25 14:36:59',
    NULL,
    '2025-10-24 14:37:22',
    '2025-10-24 14:37:22',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    28,
    'session',
    'bf8d7dfe-a579-4960-b98f-4b2414b240b0',
    '2025-10-25 15:02:46',
    NULL,
    '2025-10-24 15:02:57',
    '2025-10-24 15:02:57',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    29,
    'session',
    '7094789b-2da4-471a-aee5-49324855aecd',
    '2025-10-25 15:07:53',
    NULL,
    '2025-10-24 15:08:28',
    '2025-10-24 15:08:28',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    30,
    'session',
    'a9145087-5863-405b-9101-425853a1109a',
    '2025-10-25 15:21:11',
    NULL,
    '2025-10-24 15:21:23',
    '2025-10-24 15:21:23',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    31,
    'session',
    '733b9ec2-a74d-45e0-a3e6-6e142eabf859',
    '2025-10-25 15:21:11',
    NULL,
    '2025-10-24 15:21:33',
    '2025-10-24 15:21:33',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    32,
    'session',
    '2f30bbb3-61cf-4632-b9d2-fc5b3e5fb524',
    '2025-10-25 15:34:47',
    NULL,
    '2025-10-24 15:35:14',
    '2025-10-24 15:35:14',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    33,
    'session',
    'd8c4ab4c-002e-4f0b-8e66-93dd3e200c81',
    '2025-10-25 15:41:52',
    NULL,
    '2025-10-24 15:42:33',
    '2025-10-24 15:42:33',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    34,
    'session',
    '84b162f2-e9f1-4631-8cbf-0da6cc1cf2f4',
    '2025-10-25 15:41:52',
    NULL,
    '2025-10-24 15:42:47',
    '2025-10-24 15:42:47',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    35,
    'session',
    'bbf59916-4ea5-432b-87ee-f374ff1ce1b9',
    '2025-10-25 15:41:52',
    NULL,
    '2025-10-24 15:43:03',
    '2025-10-24 15:43:03',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    36,
    'session',
    '4b598948-fe61-4d6f-a37d-9712433cafe3',
    '2025-10-25 15:48:57',
    NULL,
    '2025-10-24 15:50:05',
    '2025-10-24 15:50:05',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    37,
    'session',
    '011a8cdb-5a94-4073-9d15-0ec273a1ba7e',
    '2025-10-25 15:48:57',
    NULL,
    '2025-10-24 15:51:12',
    '2025-10-24 15:51:12',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    38,
    'session',
    '817ebea7-3f57-4d4d-8d81-d619ef1a40b7',
    '2025-10-25 15:48:57',
    NULL,
    '2025-10-24 15:51:16',
    '2025-10-24 15:51:16',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    39,
    'session',
    '7a493d09-5a89-4a74-9800-dc7f151db307',
    '2025-10-25 15:48:57',
    NULL,
    '2025-10-24 15:52:32',
    '2025-10-24 15:52:32',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    40,
    'session',
    'a80e3b8a-07fa-4fa6-b37a-558075bfaac5',
    '2025-10-25 15:48:57',
    NULL,
    '2025-10-24 15:52:39',
    '2025-10-24 15:52:39',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    41,
    'session',
    '6a97adbc-33c3-4d14-9807-a9f6d63c9dcf',
    '2025-10-25 16:01:25',
    NULL,
    '2025-10-24 16:01:50',
    '2025-10-24 16:01:50',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    42,
    'session',
    'ff17e8a1-e879-4180-95eb-70e30618de24',
    '2025-10-25 16:01:25',
    NULL,
    '2025-10-24 16:01:57',
    '2025-10-24 16:01:57',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    43,
    'session',
    '5fe518d9-da9e-4dcb-9966-6ceef8ca8bbe',
    '2025-10-25 16:01:25',
    NULL,
    '2025-10-24 16:02:05',
    '2025-10-24 16:02:05',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    44,
    'session',
    '8ba421f9-bdc3-4ed8-8201-a773ef17b7f7',
    '2025-10-25 16:01:25',
    NULL,
    '2025-10-24 16:02:26',
    '2025-10-24 16:02:26',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    45,
    'session',
    '8834991f-762b-4c0c-9661-fc8ad6729660',
    '2025-10-25 16:10:45',
    NULL,
    '2025-10-24 16:11:11',
    '2025-10-24 16:11:11',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    46,
    'session',
    'd84f0699-6c16-4e7b-b400-627b4647a662',
    '2025-10-25 16:10:45',
    NULL,
    '2025-10-24 16:11:17',
    '2025-10-24 16:11:17',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    47,
    'session',
    'b6ddfce0-f244-43c5-ba27-f305b4d4487d',
    '2025-10-25 16:10:45',
    NULL,
    '2025-10-24 16:11:25',
    '2025-10-24 16:11:25',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    48,
    'session',
    '95fe3620-39ff-47fd-888b-29dfc7bf7b14',
    '2025-10-25 16:10:45',
    NULL,
    '2025-10-24 16:11:34',
    '2025-10-24 16:11:34',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    49,
    'session',
    'd7898670-7475-4bc9-9596-3630d61f86f0',
    '2025-10-25 16:10:45',
    NULL,
    '2025-10-24 16:11:45',
    '2025-10-24 16:11:45',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    50,
    'session',
    'd573e812-5158-4d08-a77f-1cc5915ac4d4',
    '2025-10-25 16:17:42',
    NULL,
    '2025-10-24 16:17:55',
    '2025-10-24 16:17:55',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    51,
    'session',
    '8eeea840-7695-461e-839b-f18ccac37dc8',
    '2025-10-25 16:17:42',
    NULL,
    '2025-10-24 16:18:13',
    '2025-10-24 16:18:13',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    53,
    'session',
    'e2169af0-2ca6-4818-be8e-fce4ab992d1a',
    '2025-10-26 14:36:54',
    NULL,
    '2025-10-25 14:38:32',
    '2025-10-25 14:38:32',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    54,
    'session',
    'df1d5eca-9070-4279-a603-420fcb6f5d7e',
    '2025-10-26 14:36:54',
    NULL,
    '2025-10-25 14:38:32',
    '2025-10-25 14:38:32',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    55,
    'session',
    '0b334d69-004b-44dc-ae78-3e2b8fcb72ae',
    '2025-10-26 14:36:54',
    NULL,
    '2025-10-25 14:38:39',
    '2025-10-25 14:38:39',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    56,
    'session',
    'ea9a9823-5db9-4b39-bf2f-58c85535950e',
    '2025-10-26 14:36:54',
    NULL,
    '2025-10-25 14:38:57',
    '2025-10-25 14:38:57',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    57,
    'session',
    '4272e909-9679-4d68-b665-4883b802e439',
    '2025-10-26 14:36:54',
    NULL,
    '2025-10-25 14:39:07',
    '2025-10-25 14:39:07',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    58,
    'session',
    '59774438-9f28-4590-a5fe-db1b676c2a92',
    '2025-10-26 14:36:54',
    NULL,
    '2025-10-25 14:40:30',
    '2025-10-25 14:40:30',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    59,
    'session',
    '0ee13983-fd1f-4477-8818-79631ce700d5',
    '2025-10-26 14:44:29',
    NULL,
    '2025-10-25 14:44:39',
    '2025-10-25 14:44:39',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    60,
    'session',
    'bb12f3bd-6184-42fe-b244-c999a8789f33',
    '2025-10-26 14:44:29',
    NULL,
    '2025-10-25 14:44:45',
    '2025-10-25 14:44:45',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    61,
    'session',
    '7a4df5d2-bcd3-4994-808f-d742012f6fa8',
    '2025-10-26 14:48:58',
    NULL,
    '2025-10-25 14:49:07',
    '2025-10-25 14:49:07',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    62,
    'session',
    '6387d0a9-1837-4fbb-a9a6-8ea5f82ce48b',
    '2025-10-26 14:48:58',
    NULL,
    '2025-10-25 14:50:15',
    '2025-10-25 14:50:15',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    63,
    'session',
    '03779d7d-b30b-4424-8b69-ee7d1b36320c',
    '2025-10-26 14:54:29',
    NULL,
    '2025-10-25 14:54:44',
    '2025-10-25 14:54:44',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    64,
    'session',
    'e996db43-df87-4872-90e3-ed48f2ddb418',
    '2025-10-26 14:54:29',
    NULL,
    '2025-10-25 14:55:33',
    '2025-10-25 14:55:34',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    65,
    'session',
    '3045d02c-1618-4200-abc6-9d74b107ca44',
    '2025-10-26 14:54:29',
    NULL,
    '2025-10-25 15:00:12',
    '2025-10-25 15:00:12',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    66,
    'session',
    '8aa232dd-5f4c-4f0a-b322-baeb0bab4dff',
    '2025-10-26 14:54:29',
    NULL,
    '2025-10-25 15:00:25',
    '2025-10-25 15:00:25',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    67,
    'session',
    '506719ee-9bf3-4bcc-a7b5-0f2550034c2f',
    '2025-10-26 14:54:29',
    NULL,
    '2025-10-25 15:00:36',
    '2025-10-25 15:00:36',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    68,
    'session',
    'fba863aa-938f-48ce-8624-a6bbaf263e42',
    '2025-10-26 14:54:29',
    NULL,
    '2025-10-25 15:00:43',
    '2025-10-25 15:00:43',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    69,
    'session',
    '0b95709b-b096-4cb5-8c2c-ad7ccf4df0db',
    '2025-10-26 14:54:29',
    NULL,
    '2025-10-25 15:00:48',
    '2025-10-25 15:00:48',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    70,
    'session',
    'aa1b793a-89a6-4c6e-bf38-1eb68e9f7671',
    '2025-10-26 14:54:29',
    NULL,
    '2025-10-25 15:00:54',
    '2025-10-25 15:00:54',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    71,
    'session',
    '26a675e7-5207-4103-8139-c79e6f1d44d5',
    '2025-10-26 14:54:29',
    NULL,
    '2025-10-25 15:00:58',
    '2025-10-25 15:00:58',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    72,
    'session',
    '50c43dd5-537c-47bc-bdbf-a4e2f4f9c8b3',
    '2025-10-26 15:02:03',
    NULL,
    '2025-10-25 15:02:11',
    '2025-10-25 15:02:11',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    73,
    'session',
    '705eb509-b47d-4c64-a082-f2b13239dc7a',
    '2025-10-26 15:06:26',
    NULL,
    '2025-10-25 15:06:43',
    '2025-10-25 15:06:43',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    74,
    'session',
    '5b90419f-1aa8-47da-964f-9423dfc878f8',
    '2025-10-26 15:06:26',
    NULL,
    '2025-10-25 15:13:23',
    '2025-10-25 15:13:23',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    75,
    'session',
    'f4d9ccd5-5cb6-416b-b8f4-70a1d755c7f9',
    '2025-10-26 15:06:26',
    NULL,
    '2025-10-25 15:16:08',
    '2025-10-25 15:16:08',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    76,
    'session',
    'e095e562-055e-4ca0-a354-ef8d47ff9a88',
    '2025-10-26 15:21:28',
    NULL,
    '2025-10-25 15:21:35',
    '2025-10-25 15:21:35',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    77,
    'session',
    '598cef34-f1ee-4fb1-9dee-f615f5f2ecc0',
    '2025-10-26 15:21:28',
    NULL,
    '2025-10-25 15:22:04',
    '2025-10-25 15:22:04',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    78,
    'session',
    'b1c8bfbd-2bf2-4bab-b20f-ea94d2c04e07',
    '2025-10-26 15:21:28',
    NULL,
    '2025-10-25 15:22:42',
    '2025-10-25 15:22:42',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    79,
    'session',
    'ce947c6a-52d9-45f2-bb79-bb26e0e29417',
    '2025-10-26 15:21:28',
    NULL,
    '2025-10-25 15:23:20',
    '2025-10-25 15:23:20',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    80,
    'session',
    '7ea572cd-081a-4b22-bcb3-86502caeaa7e',
    '2025-10-26 15:26:38',
    NULL,
    '2025-10-25 15:26:46',
    '2025-10-25 15:26:46',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    81,
    'session',
    'f05bc866-cf3f-47fa-ac1d-4212fe35ee6c',
    '2025-10-26 15:26:38',
    NULL,
    '2025-10-25 15:26:57',
    '2025-10-25 15:26:57',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    82,
    'session',
    '29ae4265-0565-4856-b490-466bf4aed6c6',
    '2025-10-26 15:26:38',
    NULL,
    '2025-10-25 15:27:23',
    '2025-10-25 15:27:23',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    83,
    'session',
    '7edc962c-f082-4fec-a4ef-d7549cc9e268',
    '2025-10-26 15:43:28',
    NULL,
    '2025-10-25 15:44:16',
    '2025-10-25 15:44:16',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    84,
    'session',
    '9a79b752-c491-4c09-bf05-15da46ea571a',
    '2025-10-26 15:53:48',
    NULL,
    '2025-10-25 15:56:51',
    '2025-10-25 15:56:51',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    85,
    'session',
    '352e5642-c548-452f-b334-42e9dccd9e54',
    '2025-10-26 15:53:48',
    NULL,
    '2025-10-25 15:58:04',
    '2025-10-25 15:58:04',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    86,
    'session',
    'fb5efc9d-490d-46e1-bb4b-a30d6e90960e',
    '2025-10-26 16:04:00',
    NULL,
    '2025-10-25 16:04:08',
    '2025-10-25 16:04:08',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    87,
    'session',
    'e8eba4c8-e76b-4506-9a6e-68fc1b802a8a',
    '2025-10-26 16:08:33',
    NULL,
    '2025-10-25 16:08:53',
    '2025-10-25 16:08:53',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    88,
    'session',
    '4722eb19-b0ac-41b2-9fe8-2ef0025d5cfa',
    '2025-10-26 16:11:38',
    NULL,
    '2025-10-25 16:11:48',
    '2025-10-25 16:11:48',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    89,
    'session',
    '4f292151-6e73-4d85-9522-ebe98af7e98c',
    '2025-10-26 16:16:21',
    NULL,
    '2025-10-25 16:16:29',
    '2025-10-25 16:16:30',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    90,
    'session',
    '0bc521a0-b7a2-4226-8162-fa3229ae79e5',
    '2025-10-26 16:16:21',
    NULL,
    '2025-10-25 16:17:30',
    '2025-10-25 16:17:30',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    91,
    'session',
    '78157140-8d43-4613-b3e0-78f563425eaf',
    '2025-10-26 18:15:16',
    NULL,
    '2025-10-25 18:15:35',
    '2025-10-25 18:15:35',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    92,
    'session',
    'f949bb57-742e-4b63-95a1-102ca0acdee8',
    '2025-10-26 18:15:16',
    NULL,
    '2025-10-25 18:18:53',
    '2025-10-25 18:18:53',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    93,
    'session',
    '789f3fac-9137-4096-95ed-87af8e7b8fc0',
    '2025-10-26 18:15:16',
    NULL,
    '2025-10-25 18:21:09',
    '2025-10-25 18:21:09',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    94,
    'session',
    '63eb58ea-a3af-464f-a3f2-0320797eec41',
    '2025-10-26 18:28:01',
    NULL,
    '2025-10-25 18:28:21',
    '2025-10-25 18:28:21',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    95,
    'session',
    '01c806c5-fb3b-40ea-98a8-06bd2e192aa5',
    '2025-10-26 18:35:24',
    NULL,
    '2025-10-25 18:35:39',
    '2025-10-25 18:35:39',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    96,
    'session',
    '656547b3-659b-4126-b155-f09bf67e1f1b',
    '2025-10-26 18:44:34',
    NULL,
    '2025-10-25 18:46:18',
    '2025-10-25 18:46:18',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    97,
    'session',
    '222dddb8-2dd4-41a6-8875-e52f1afac11e',
    '2025-10-26 23:23:55',
    NULL,
    '2025-10-25 23:24:08',
    '2025-10-25 23:24:08',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    98,
    'session',
    'fdc07b9f-bf32-45bc-8f2c-8a8eef902611',
    '2025-10-26 23:36:10',
    NULL,
    '2025-10-25 23:36:37',
    '2025-10-25 23:36:37',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    99,
    'session',
    '71371e90-4250-485c-b892-56fff4c9ac3c',
    '2025-10-26 23:36:10',
    NULL,
    '2025-10-25 23:37:35',
    '2025-10-25 23:37:35',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    100,
    'session',
    'a08335d3-a876-4b21-a0a1-27491e4f2978',
    '2025-10-26 23:42:50',
    NULL,
    '2025-10-25 23:43:10',
    '2025-10-25 23:43:10',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    101,
    'session',
    '44830cf1-759f-4ade-bd16-881df78484de',
    '2025-10-26 23:52:41',
    NULL,
    '2025-10-25 23:53:00',
    '2025-10-25 23:53:00',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    102,
    'session',
    '11446d3a-ecd0-42e5-8a92-7b11f55207f4',
    '2025-10-26 23:56:29',
    NULL,
    '2025-10-25 23:56:55',
    '2025-10-25 23:56:55',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    103,
    'session',
    '36005cfe-79d7-48fd-896e-b135a0c14e00',
    '2025-10-26 23:56:29',
    NULL,
    '2025-10-25 23:57:11',
    '2025-10-25 23:57:11',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    104,
    'session',
    '9665083a-46aa-42a2-b3d3-ebe042a9ce0c',
    '2025-10-27 00:09:13',
    NULL,
    '2025-10-26 00:10:01',
    '2025-10-26 00:10:01',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    105,
    'session',
    '854ba9b5-744d-497c-8c3a-30261867d024',
    '2025-10-27 00:22:18',
    NULL,
    '2025-10-26 00:22:39',
    '2025-10-26 00:22:39',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    106,
    'session',
    '0e36d429-f21f-47ac-bf45-b41154ff7aa7',
    '2025-10-27 00:26:09',
    NULL,
    '2025-10-26 00:26:33',
    '2025-10-26 00:26:33',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    107,
    'session',
    'f69999bb-9e10-48bb-9206-a0ce3b0d372b',
    '2025-10-27 00:31:43',
    NULL,
    '2025-10-26 00:32:02',
    '2025-10-26 00:32:02',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    108,
    'session',
    '0a8d4968-9c06-47a4-9134-7ad4d64a9b67',
    '2025-10-27 00:31:43',
    NULL,
    '2025-10-26 00:32:44',
    '2025-10-26 00:32:44',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    109,
    'session',
    'cc9b2935-45e9-41d7-bc52-d5949b41367c',
    '2025-10-27 00:31:43',
    NULL,
    '2025-10-26 00:34:09',
    '2025-10-26 00:34:09',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    110,
    'session',
    '85087ee6-479d-4e81-829d-f233176f10c2',
    '2025-10-27 00:31:43',
    NULL,
    '2025-10-26 00:34:36',
    '2025-10-26 00:34:36',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    111,
    'session',
    '2f0b813e-eaa2-4876-8a91-bdc55ef0c37b',
    '2025-10-27 00:36:31',
    NULL,
    '2025-10-26 00:37:00',
    '2025-10-26 00:37:00',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    112,
    'session',
    '72a18c00-bfe6-4925-8f77-913a46fca1bf',
    '2025-10-27 00:36:31',
    NULL,
    '2025-10-26 00:37:10',
    '2025-10-26 00:37:10',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    113,
    'session',
    'c3349a29-a28e-4b51-a170-13d6d5801998',
    '2025-10-27 00:38:52',
    NULL,
    '2025-10-26 00:39:01',
    '2025-10-26 00:39:01',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    114,
    'session',
    '60cfc57f-c230-4b6d-aca2-41adb55cfa46',
    '2025-10-27 00:38:52',
    NULL,
    '2025-10-26 00:39:19',
    '2025-10-26 00:39:19',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    115,
    'session',
    '19489100-78a5-42aa-a689-4c512b979d88',
    '2025-10-27 00:42:30',
    NULL,
    '2025-10-26 00:43:51',
    '2025-10-26 00:43:51',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    116,
    'session',
    '60a4b2af-07d7-46d8-b3c2-da592522df81',
    '2025-10-27 00:42:30',
    NULL,
    '2025-10-26 00:44:45',
    '2025-10-26 00:44:45',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    117,
    'session',
    'fe232e9c-f2e7-45fb-abd5-b797d09f17bd',
    '2025-10-27 00:48:26',
    NULL,
    '2025-10-26 00:48:42',
    '2025-10-26 00:48:42',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    118,
    'session',
    '5fa608c5-aa5e-4f13-92cc-f6603f8e9805',
    '2025-10-27 00:52:15',
    NULL,
    '2025-10-26 00:52:32',
    '2025-10-26 00:52:32',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    119,
    'session',
    '4b795329-4e24-4ca0-9705-fbccbce55fc0',
    '2025-10-27 00:55:42',
    NULL,
    '2025-10-26 00:55:51',
    '2025-10-26 00:55:51',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    120,
    'session',
    '1f6d7459-78d5-4766-a8f7-db4ea780c6be',
    '2025-10-27 00:59:51',
    NULL,
    '2025-10-26 01:00:12',
    '2025-10-26 01:00:12',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    121,
    'session',
    'b789a7ce-5639-4b14-90b8-0966eda752e8',
    '2025-10-27 00:59:51',
    NULL,
    '2025-10-26 01:00:45',
    '2025-10-26 01:00:45',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    122,
    'session',
    '5ec5e359-25c6-4e45-bd7c-6f8bcff17589',
    '2025-10-27 01:02:43',
    NULL,
    '2025-10-26 01:03:15',
    '2025-10-26 01:03:15',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    123,
    'session',
    '83019af9-3e39-4f02-95f0-b9e57a276791',
    '2025-10-27 01:06:56',
    NULL,
    '2025-10-26 01:07:28',
    '2025-10-26 01:07:28',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    124,
    'session',
    '9d837bf0-7756-40b5-a6d9-a035cb6e2eb8',
    '2025-10-27 01:06:56',
    NULL,
    '2025-10-26 01:07:40',
    '2025-10-26 01:07:40',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    125,
    'session',
    '0aafb8f9-6daa-4d1c-8809-a116876c8e5d',
    '2025-10-27 01:11:42',
    NULL,
    '2025-10-26 01:12:05',
    '2025-10-26 01:12:05',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    126,
    'session',
    '44cbfcb8-cf7a-4ed2-a225-ce7ffe938e54',
    '2025-10-27 01:14:14',
    NULL,
    '2025-10-26 01:14:31',
    '2025-10-26 01:14:31',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    127,
    'session',
    '00b14d9a-403b-449b-9c8f-31edbbc9c4da',
    '2025-10-27 01:14:14',
    NULL,
    '2025-10-26 01:15:20',
    '2025-10-26 01:15:20',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    128,
    'session',
    'e638c433-d8d6-4732-806b-fdb65a24ae0b',
    '2025-10-27 01:24:39',
    NULL,
    '2025-10-26 01:25:14',
    '2025-10-26 01:25:14',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    129,
    'session',
    '4211e9c3-1c08-414f-b481-60b48269626e',
    '2025-10-27 01:29:29',
    NULL,
    '2025-10-26 01:31:43',
    '2025-10-26 01:31:43',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    130,
    'session',
    '6ea32686-afaf-45ed-becd-a454eb72988c',
    '2025-10-27 01:40:22',
    NULL,
    '2025-10-26 01:42:24',
    '2025-10-26 01:42:24',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    131,
    'session',
    '693d1444-1c94-4273-9f30-8009d2787c9a',
    '2025-10-27 01:47:41',
    NULL,
    '2025-10-26 01:49:51',
    '2025-10-26 01:49:51',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    132,
    'session',
    '0bdab2d2-8038-4094-96ea-1de93311929b',
    '2025-10-27 04:34:40',
    NULL,
    '2025-10-26 04:34:49',
    '2025-10-26 04:34:49',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    133,
    'session',
    '45db51d9-4e0f-4453-92a1-3aa318930602',
    '2025-10-27 04:34:40',
    NULL,
    '2025-10-26 04:36:39',
    '2025-10-26 04:36:39',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    134,
    'session',
    'ea135528-cddb-4fc5-97fc-141e7c77e478',
    '2025-10-27 04:34:40',
    NULL,
    '2025-10-26 04:36:46',
    '2025-10-26 04:36:46',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    135,
    'session',
    'd8e43c26-2830-4a7b-be15-aee2304dd0f0',
    '2025-10-27 04:44:20',
    NULL,
    '2025-10-26 04:52:39',
    '2025-10-26 04:52:40',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    136,
    'session',
    '02973d73-507f-4506-9047-85806ba77a7d',
    '2025-10-27 04:44:20',
    NULL,
    '2025-10-26 04:53:29',
    '2025-10-26 04:53:29',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    137,
    'session',
    'cf7dff8e-07a5-499f-982e-d471f5aed419',
    '2025-10-27 04:44:20',
    NULL,
    '2025-10-26 04:55:48',
    '2025-10-26 04:55:48',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    138,
    'session',
    '0c5d12c5-8a44-4c59-a998-cab722f61e02',
    '2025-10-27 04:44:20',
    NULL,
    '2025-10-26 04:58:09',
    '2025-10-26 04:58:09',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    139,
    'session',
    '3fe151ae-d71b-4e6f-bd8e-71250bcde0fa',
    '2025-10-27 04:44:20',
    NULL,
    '2025-10-26 04:59:26',
    '2025-10-26 04:59:26',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    140,
    'session',
    'ba47a391-7552-404b-86c8-d8db9494808a',
    '2025-10-27 04:44:20',
    NULL,
    '2025-10-26 05:02:10',
    '2025-10-26 05:02:10',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    141,
    'session',
    'a67a1508-96f3-4de4-81d4-d2238375550e',
    '2025-10-27 05:05:38',
    NULL,
    '2025-10-26 05:07:59',
    '2025-10-26 05:07:59',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    142,
    'session',
    '40c7ce3f-9d6c-4843-a094-cd652825b7cd',
    '2025-10-27 05:05:38',
    NULL,
    '2025-10-26 05:08:42',
    '2025-10-26 05:08:42',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    143,
    'session',
    'c0b01a08-c2a8-4f42-bab2-56746643abd6',
    '2025-10-27 05:05:38',
    NULL,
    '2025-10-26 05:11:36',
    '2025-10-26 05:11:36',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    144,
    'session',
    '5f9ff276-32bc-4ebe-bb09-d207365de3a0',
    '2025-10-27 05:05:38',
    NULL,
    '2025-10-26 05:14:28',
    '2025-10-26 05:14:28',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    145,
    'session',
    'ac6530ff-0655-4805-893e-a2286c31babe',
    '2025-10-27 05:05:38',
    NULL,
    '2025-10-26 05:19:58',
    '2025-10-26 05:19:58',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    146,
    'session',
    'dc57ed2b-89e1-4c18-8027-75fd10914a67',
    '2025-10-27 05:05:38',
    NULL,
    '2025-10-26 05:22:59',
    '2025-10-26 05:22:59',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    147,
    'session',
    'f418de92-1b37-4407-a432-b8abbc6f8ced',
    '2025-10-27 05:05:38',
    NULL,
    '2025-10-26 05:23:19',
    '2025-10-26 05:23:19',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    148,
    'session',
    'f04a691a-1f86-4250-8171-1514aedc8604',
    '2025-10-27 05:05:38',
    NULL,
    '2025-10-26 05:27:08',
    '2025-10-26 05:27:08',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    149,
    'session',
    'd2de186b-abaa-4224-a12d-84c34197e938',
    '2025-10-27 05:05:38',
    NULL,
    '2025-10-26 05:27:27',
    '2025-10-26 05:27:27',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    150,
    'session',
    '5ffbe8fb-f7d7-4317-a819-4e50b20e49c9',
    '2025-10-27 05:05:38',
    NULL,
    '2025-10-26 05:30:26',
    '2025-10-26 05:30:26',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    151,
    'session',
    'beac2f18-86f4-46ba-8ba9-6763ca50dec5',
    '2025-10-27 05:05:38',
    NULL,
    '2025-10-26 05:30:51',
    '2025-10-26 05:30:51',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    152,
    'session',
    'b0cd53f3-addf-4bf5-9e94-cba36457331c',
    '2025-10-27 05:05:38',
    NULL,
    '2025-10-26 05:33:04',
    '2025-10-26 05:33:04',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    153,
    'session',
    'bd697277-9f09-4734-a0bf-03cb6e06515d',
    '2025-10-27 05:05:38',
    NULL,
    '2025-10-26 05:39:19',
    '2025-10-26 05:39:20',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    154,
    'session',
    'db195e54-7fd0-4713-a306-405fc124545d',
    '2025-10-27 05:05:38',
    NULL,
    '2025-10-26 05:43:29',
    '2025-10-26 05:43:29',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    155,
    'session',
    '5852079c-9408-472b-8bf3-f12d3225743a',
    '2025-10-27 05:45:22',
    NULL,
    '2025-10-26 05:45:35',
    '2025-10-26 05:45:35',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    156,
    'session',
    'd8a4ad57-fcd4-40f8-ae37-e28399fe669d',
    '2025-10-27 05:51:33',
    NULL,
    '2025-10-26 05:51:49',
    '2025-10-26 05:51:49',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    157,
    'session',
    '4d835520-8c40-4ea7-bd51-df2bd4c05f87',
    '2025-10-27 05:51:33',
    NULL,
    '2025-10-26 05:52:18',
    '2025-10-26 05:52:18',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    158,
    'session',
    '6ce04209-248f-45f3-8551-0a42d023f913',
    '2025-10-27 05:54:11',
    NULL,
    '2025-10-26 05:54:26',
    '2025-10-26 05:54:26',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    159,
    'session',
    '33accb58-1bbe-41df-a617-66fee6ad3075',
    '2025-10-27 06:01:20',
    NULL,
    '2025-10-26 06:01:36',
    '2025-10-26 06:01:36',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    160,
    'session',
    'f300b4cf-4f8d-498f-ad5a-cc14582fdc9b',
    '2025-10-27 06:03:37',
    NULL,
    '2025-10-26 06:03:53',
    '2025-10-26 06:03:53',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    161,
    'session',
    '07749151-2b3a-4b48-b246-1a1a9ca1fa5f',
    '2025-10-27 06:03:37',
    NULL,
    '2025-10-26 06:04:05',
    '2025-10-26 06:04:05',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    162,
    'session',
    '2f8e98a6-4f31-45eb-8905-5fbaf3e27fad',
    '2025-10-27 06:05:33',
    NULL,
    '2025-10-26 06:05:47',
    '2025-10-26 06:05:47',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    163,
    'session',
    '11fc2de0-b913-46f9-b1e5-0b541a7a02e6',
    '2025-10-27 06:05:33',
    NULL,
    '2025-10-26 06:06:03',
    '2025-10-26 06:06:03',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    164,
    'session',
    'b114f716-dcc9-490a-bb1f-8cb438058cc9',
    '2025-10-27 06:05:33',
    NULL,
    '2025-10-26 06:06:11',
    '2025-10-26 06:06:11',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    165,
    'session',
    '3a90b8a4-82fd-42fb-881d-5732a8681809',
    '2025-10-27 06:08:45',
    NULL,
    '2025-10-26 06:09:01',
    '2025-10-26 06:09:01',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    166,
    'session',
    '488ef35f-d925-46ee-873b-2dd1cd6aa335',
    '2025-10-27 06:08:45',
    NULL,
    '2025-10-26 06:09:13',
    '2025-10-26 06:09:13',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    167,
    'session',
    '54ffc124-17be-469f-8651-89c8dd6f3a83',
    '2025-10-27 06:17:06',
    NULL,
    '2025-10-26 06:17:21',
    '2025-10-26 06:17:21',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    168,
    'session',
    '8a9e0db2-7818-4fda-b87d-5b6be4656ec1',
    '2025-10-27 06:20:11',
    NULL,
    '2025-10-26 06:20:24',
    '2025-10-26 06:20:24',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    169,
    'session',
    '5f622c17-574b-4b04-bfb2-941f04e68676',
    '2025-10-27 06:24:20',
    NULL,
    '2025-10-26 06:24:31',
    '2025-10-26 06:24:31',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    170,
    'session',
    '08469947-f93e-4f42-8f96-6d25c6ba5327',
    '2025-10-27 06:36:05',
    NULL,
    '2025-10-26 06:39:48',
    '2025-10-26 06:39:48',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    171,
    'session',
    '2687f67f-f860-4b48-9927-fa30112e36c4',
    '2025-10-27 06:36:05',
    NULL,
    '2025-10-26 06:40:38',
    '2025-10-26 06:40:38',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    172,
    'session',
    '8b614d20-a574-47d8-aed0-920d37d7425d',
    '2025-10-27 06:36:05',
    NULL,
    '2025-10-26 06:43:43',
    '2025-10-26 06:43:43',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    173,
    'session',
    'e233870f-660f-4396-8045-5fc360aed24b',
    '2025-10-27 06:36:05',
    NULL,
    '2025-10-26 06:50:39',
    '2025-10-26 06:50:39',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    174,
    'session',
    '7755fc8a-f86e-46fd-8fab-0ae65827b732',
    '2025-10-27 07:09:37',
    NULL,
    '2025-10-26 07:09:54',
    '2025-10-26 07:09:54',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    175,
    'session',
    'de58eba3-f934-4189-891e-7f6dabd59003',
    '2025-10-27 07:10:55',
    NULL,
    '2025-10-26 07:11:10',
    '2025-10-26 07:11:10',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    176,
    'session',
    'ea8b2c95-3219-458b-bd79-86018ffedc1e',
    '2025-10-27 07:12:42',
    NULL,
    '2025-10-26 07:13:01',
    '2025-10-26 07:13:01',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    177,
    'session',
    '441c4c71-7f6d-4683-be11-116333613e0d',
    '2025-10-27 07:29:56',
    NULL,
    '2025-10-26 07:30:39',
    '2025-10-26 07:30:39',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    178,
    'session',
    '7da58abb-cd67-4138-a159-d616374e0e6a',
    '2025-10-27 07:32:34',
    NULL,
    '2025-10-26 07:32:47',
    '2025-10-26 07:32:47',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    179,
    'session',
    '66206dd6-de02-4c96-bce5-e87ac2c89903',
    '2025-10-27 07:32:34',
    NULL,
    '2025-10-26 07:33:05',
    '2025-10-26 07:33:05',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    180,
    'session',
    '57af95d7-9ff5-4d56-9f14-aec1a6d876cf',
    '2025-10-27 07:40:21',
    NULL,
    '2025-10-26 07:41:52',
    '2025-10-26 07:41:53',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    181,
    'session',
    '98f4df00-ff48-4ce8-8955-275adbc7656a',
    '2025-10-27 07:44:55',
    NULL,
    '2025-10-26 08:05:15',
    '2025-10-26 08:05:15',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    182,
    'session',
    'cc4c929c-85b6-43a6-a6d0-c745a6da81fb',
    '2025-10-27 07:44:55',
    NULL,
    '2025-10-26 08:05:42',
    '2025-10-26 08:05:42',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    183,
    'session',
    'a92d1ba9-983d-4d69-991f-61ea6d1d9d57',
    '2025-10-27 07:44:55',
    NULL,
    '2025-10-26 08:06:55',
    '2025-10-26 08:06:55',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    184,
    'session',
    'fb3e39c4-9d4d-4de3-b212-b5adfc9f6db2',
    '2025-10-27 16:41:21',
    NULL,
    '2025-10-26 16:41:43',
    '2025-10-26 16:41:43',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    185,
    'session',
    '0e58e06f-13a8-4c11-9fdd-66fd8cd9bc9f',
    '2025-10-27 16:46:35',
    NULL,
    '2025-10-26 16:46:49',
    '2025-10-26 16:46:49',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    186,
    'session',
    '7763aa1f-3568-4f03-bd61-ef3a60e9ebd9',
    '2025-10-27 16:50:27',
    NULL,
    '2025-10-26 16:50:53',
    '2025-10-26 16:50:53',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    187,
    'session',
    '88f0e769-fd42-478a-ab14-e91a6e6fa9a8',
    '2025-10-27 17:44:17',
    NULL,
    '2025-10-26 17:45:13',
    '2025-10-26 17:45:13',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    188,
    'session',
    '4a62f72f-d397-4e84-9c24-81e17459aabf',
    '2025-10-27 17:53:02',
    NULL,
    '2025-10-26 17:55:32',
    '2025-10-26 17:55:32',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    189,
    'session',
    '05061266-c1ae-4cd7-bb89-36dd1d872aa1',
    '2025-10-27 17:53:02',
    NULL,
    '2025-10-26 17:56:09',
    '2025-10-26 17:56:09',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    190,
    'session',
    'ddbb84c8-5bfc-46de-a9e7-8a849eb7b044',
    '2025-10-27 18:01:45',
    NULL,
    '2025-10-26 18:01:54',
    '2025-10-26 18:01:54',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    191,
    'session',
    'c3fd244a-83da-49c4-9ad9-9cbfc7fd52db',
    '2025-10-27 18:08:11',
    NULL,
    '2025-10-26 18:08:24',
    '2025-10-26 18:08:24',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    192,
    'session',
    '2cd1dc6b-73c2-452c-91d3-4b76e2815c3b',
    '2025-10-27 18:14:05',
    NULL,
    '2025-10-26 18:14:29',
    '2025-10-26 18:14:29',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    193,
    'session',
    '37aaecc0-fa13-43ed-967a-52dc959c242f',
    '2025-10-27 18:27:58',
    NULL,
    '2025-10-26 18:28:15',
    '2025-10-26 18:28:15',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    194,
    'session',
    '69d1c4f7-4374-46ce-a4b9-4056dcfd6c41',
    '2025-10-27 18:31:17',
    NULL,
    '2025-10-26 18:33:20',
    '2025-10-26 18:33:20',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    195,
    'session',
    '99eae437-eefa-4fd3-95bf-f2229244b699',
    '2025-10-27 18:31:17',
    NULL,
    '2025-10-26 18:39:20',
    '2025-10-26 18:39:20',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    196,
    'session',
    '055490ac-4184-4fca-9f5f-3bbdb2cac5ff',
    '2025-10-27 18:31:17',
    NULL,
    '2025-10-26 18:39:53',
    '2025-10-26 18:39:53',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    197,
    'session',
    '604195dc-35db-42b8-a266-d75c5fe9a6e0',
    '2025-10-27 18:45:38',
    NULL,
    '2025-10-26 18:48:26',
    '2025-10-26 18:48:26',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    198,
    'session',
    '9a0cac87-2b8a-451a-9149-b069e260bc69',
    '2025-10-27 18:53:44',
    NULL,
    '2025-10-26 18:53:56',
    '2025-10-26 18:53:56',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    199,
    'session',
    '63d264b6-e830-49bb-94ff-1e70a8c3da40',
    '2025-10-27 18:53:44',
    NULL,
    '2025-10-26 18:56:55',
    '2025-10-26 18:56:55',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    200,
    'session',
    'b5031c1a-abe8-47be-9817-75f703748d1b',
    '2025-10-27 18:53:44',
    NULL,
    '2025-10-26 19:02:01',
    '2025-10-26 19:02:01',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    201,
    'session',
    '3b744327-b6a0-42fd-bf07-8b973ed28292',
    '2025-10-27 20:28:33',
    NULL,
    '2025-10-26 20:29:05',
    '2025-10-26 20:29:05',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    202,
    'session',
    '3847d64f-349d-44a0-8d3e-23294cf3c2e5',
    '2025-10-27 20:33:38',
    NULL,
    '2025-10-26 20:34:02',
    '2025-10-26 20:34:02',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    203,
    'session',
    '1f64ce9c-1ed1-4a3b-af2e-d513c8a53240',
    '2025-10-27 20:39:31',
    NULL,
    '2025-10-26 20:40:18',
    '2025-10-26 20:40:18',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    204,
    'session',
    'd48e8a0e-6917-439a-a745-870020bf5587',
    '2025-10-27 21:07:47',
    NULL,
    '2025-10-26 21:08:18',
    '2025-10-26 21:08:18',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    205,
    'session',
    '1d385f8d-2771-448d-9a1c-69703b581b3d',
    '2025-10-27 21:11:22',
    NULL,
    '2025-10-26 21:11:43',
    '2025-10-26 21:11:43',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    206,
    'session',
    '9dd55886-b22c-43ac-8ee5-f4d285e31c25',
    '2025-10-27 21:17:28',
    NULL,
    '2025-10-26 21:20:39',
    '2025-10-26 21:20:39',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    207,
    'session',
    'fda10194-eb09-4a1e-af57-243f98b4239e',
    '2025-10-27 21:17:28',
    NULL,
    '2025-10-26 21:20:39',
    '2025-10-26 21:20:39',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    208,
    'session',
    '57d0a4f5-20d4-4ff1-93d3-8fbc765e6093',
    '2025-10-27 21:17:28',
    NULL,
    '2025-10-26 21:20:50',
    '2025-10-26 21:20:50',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    209,
    'session',
    'b4a4d09c-58a9-489e-bf55-ec4f5f1cfc5a',
    '2025-10-27 21:23:37',
    NULL,
    '2025-10-26 21:23:52',
    '2025-10-26 21:23:52',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    210,
    'session',
    'd5e8c446-435a-4635-92ba-985a3471a096',
    '2025-10-27 21:29:14',
    NULL,
    '2025-10-26 21:29:21',
    '2025-10-26 21:29:21',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    211,
    'session',
    '35326e8c-3db0-4cab-a823-c11bfa5c2d3e',
    '2025-10-27 21:29:14',
    NULL,
    '2025-10-26 21:29:49',
    '2025-10-26 21:29:49',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    212,
    'session',
    '0b65b4df-b047-4d71-a3e8-10aae70edecd',
    '2025-10-27 23:59:51',
    NULL,
    '2025-10-27 00:00:18',
    '2025-10-27 00:00:18',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    213,
    'session',
    'ea561c50-e546-490f-9c5a-92fe056f2ad3',
    '2025-10-27 23:59:51',
    NULL,
    '2025-10-27 00:01:09',
    '2025-10-27 00:01:09',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    214,
    'session',
    '49cdacfb-fe61-47b7-b60c-eee1b9197fc7',
    '2025-10-27 23:59:51',
    NULL,
    '2025-10-27 00:01:13',
    '2025-10-27 00:01:13',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    215,
    'session',
    'ed39bd09-1c18-42cf-ab2f-3b4e9ff0a115',
    '2025-10-27 23:59:51',
    NULL,
    '2025-10-27 00:01:18',
    '2025-10-27 00:01:18',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    216,
    'session',
    '67691177-4fbf-47ee-83ec-cc6bc8606c94',
    '2025-10-27 23:59:51',
    NULL,
    '2025-10-27 00:04:54',
    '2025-10-27 00:04:54',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    217,
    'session',
    '3f29df84-14c2-4dd6-8aeb-15ce4ad63add',
    '2025-10-27 23:59:51',
    NULL,
    '2025-10-27 00:04:58',
    '2025-10-27 00:04:58',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    218,
    'session',
    '384f2466-35c7-4297-8918-792f62daa8fe',
    '2025-10-27 23:59:51',
    NULL,
    '2025-10-27 00:05:03',
    '2025-10-27 00:05:03',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    219,
    'session',
    'a94304f2-7345-4873-8bd5-857406ed0ec9',
    '2025-10-27 23:59:51',
    NULL,
    '2025-10-27 00:05:06',
    '2025-10-27 00:05:06',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    220,
    'session',
    '92e7b0ab-7ee3-46ef-9b2d-e6768fcf85b7',
    '2025-10-28 00:07:09',
    NULL,
    '2025-10-27 00:08:59',
    '2025-10-27 00:08:59',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    221,
    'session',
    'dea0b3fa-aa7e-4d2e-9add-cd1db658b817',
    '2025-10-28 00:12:33',
    NULL,
    '2025-10-27 00:13:07',
    '2025-10-27 00:13:07',
    41
  );
INSERT INTO
  `Tokens` (
    `id`,
    `type`,
    `uuid`,
    `expiredAt`,
    `redirectUrl`,
    `createdAt`,
    `updatedAt`,
    `userId`
  )
VALUES
  (
    222,
    'session',
    '1498d585-d4e1-4f13-a27e-3c4b592c82af',
    '2025-10-28 00:24:15',
    NULL,
    '2025-10-27 00:25:24',
    '2025-10-27 00:25:24',
    41
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: users
# ------------------------------------------------------------

INSERT INTO
  `users` (
    `id`,
    `login`,
    `password`,
    `fullName`,
    `email`,
    `verified`,
    `avatar`,
    `rating`,
    `role`,
    `createdAt`,
    `updatedAt`,
    `emailVerified`,
    `profilePicture`
  )
VALUES
  (
    41,
    'admin',
    '$2b$10$eKGbowZAVF.nrNF5eLWLieQzv3XuAHzb6JQySIGEkxQTtcPt/dzr2',
    'Super Admin',
    'admin@example.com',
    1,
    'uploads/avatars/default.jpg',
    228,
    'admin',
    '2025-10-24 00:30:09',
    '2025-10-27 00:26:27',
    1,
    NULL
  );

/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
