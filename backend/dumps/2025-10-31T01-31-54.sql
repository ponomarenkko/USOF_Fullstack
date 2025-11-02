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
) ENGINE = InnoDB AUTO_INCREMENT = 21 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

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
) ENGINE = InnoDB AUTO_INCREMENT = 60 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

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
) ENGINE = InnoDB AUTO_INCREMENT = 60 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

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
) ENGINE = InnoDB AUTO_INCREMENT = 56 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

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
) ENGINE = InnoDB AUTO_INCREMENT = 282 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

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
) ENGINE = InnoDB AUTO_INCREMENT = 53 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: Categories
# ------------------------------------------------------------

INSERT INTO
  `Categories` (`id`, `title`, `content`)
VALUES
  (
    10,
    'Algorithms and Data Structures',
    'Algorithms and Data Structures'
  );
INSERT INTO
  `Categories` (`id`, `title`, `content`)
VALUES
  (
    11,
    'C Language and Systems Programming',
    'C Language and Systems Programming'
  );
INSERT INTO
  `Categories` (`id`, `title`, `content`)
VALUES
  (
    12,
    'Web Development',
    'Web Development (JavaScript &#x2F; Node.js &#x2F; React)'
  );
INSERT INTO
  `Categories` (`id`, `title`, `content`)
VALUES
  (13, 'Databases and SQL', 'Databases and SQL');
INSERT INTO
  `Categories` (`id`, `title`, `content`)
VALUES
  (14, 'Git and DevOps', 'Git &amp; DevOps');
INSERT INTO
  `Categories` (`id`, `title`, `content`)
VALUES
  (15, 'Security', 'Security Security');
INSERT INTO
  `Categories` (`id`, `title`, `content`)
VALUES
  (17, 'Cryptography', 'CryptographyCryptography');
INSERT INTO
  `Categories` (`id`, `title`, `content`)
VALUES
  (20, 'usoftestcategory', 'usoftestcategory');

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: Comments
# ------------------------------------------------------------

INSERT INTO
  `Comments` (
    `id`,
    `content`,
    `rating`,
    `createdAt`,
    `updatedAt`,
    `userId`,
    `commentId`,
    `postId`
  )
VALUES
  (
    48,
    NULL,
    0,
    '2025-10-29 05:15:39',
    '2025-10-29 05:15:55',
    NULL,
    NULL,
    34
  );
INSERT INTO
  `Comments` (
    `id`,
    `content`,
    `rating`,
    `createdAt`,
    `updatedAt`,
    `userId`,
    `commentId`,
    `postId`
  )
VALUES
  (
    49,
    NULL,
    0,
    '2025-10-29 05:15:47',
    '2025-10-29 05:15:54',
    NULL,
    48,
    34
  );
INSERT INTO
  `Comments` (
    `id`,
    `content`,
    `rating`,
    `createdAt`,
    `updatedAt`,
    `userId`,
    `commentId`,
    `postId`
  )
VALUES
  (
    50,
    NULL,
    0,
    '2025-10-29 05:43:58',
    '2025-10-29 06:06:37',
    NULL,
    NULL,
    34
  );
INSERT INTO
  `Comments` (
    `id`,
    `content`,
    `rating`,
    `createdAt`,
    `updatedAt`,
    `userId`,
    `commentId`,
    `postId`
  )
VALUES
  (
    51,
    NULL,
    0,
    '2025-10-29 06:06:41',
    '2025-10-29 17:47:30',
    NULL,
    NULL,
    34
  );
INSERT INTO
  `Comments` (
    `id`,
    `content`,
    `rating`,
    `createdAt`,
    `updatedAt`,
    `userId`,
    `commentId`,
    `postId`
  )
VALUES
  (
    52,
    NULL,
    0,
    '2025-10-29 17:47:18',
    '2025-10-29 17:47:29',
    NULL,
    51,
    34
  );
INSERT INTO
  `Comments` (
    `id`,
    `content`,
    `rating`,
    `createdAt`,
    `updatedAt`,
    `userId`,
    `commentId`,
    `postId`
  )
VALUES
  (
    53,
    NULL,
    0,
    '2025-10-30 11:05:00',
    '2025-10-30 12:25:13',
    NULL,
    NULL,
    34
  );
INSERT INTO
  `Comments` (
    `id`,
    `content`,
    `rating`,
    `createdAt`,
    `updatedAt`,
    `userId`,
    `commentId`,
    `postId`
  )
VALUES
  (
    55,
    NULL,
    0,
    '2025-10-30 12:26:41',
    '2025-10-30 12:27:17',
    NULL,
    NULL,
    34
  );
INSERT INTO
  `Comments` (
    `id`,
    `content`,
    `rating`,
    `createdAt`,
    `updatedAt`,
    `userId`,
    `commentId`,
    `postId`
  )
VALUES
  (
    56,
    NULL,
    0,
    '2025-10-30 12:27:06',
    '2025-10-30 12:27:18',
    NULL,
    NULL,
    34
  );
INSERT INTO
  `Comments` (
    `id`,
    `content`,
    `rating`,
    `createdAt`,
    `updatedAt`,
    `userId`,
    `commentId`,
    `postId`
  )
VALUES
  (
    57,
    NULL,
    0,
    '2025-10-30 13:40:07',
    '2025-10-30 13:40:41',
    NULL,
    NULL,
    55
  );
INSERT INTO
  `Comments` (
    `id`,
    `content`,
    `rating`,
    `createdAt`,
    `updatedAt`,
    `userId`,
    `commentId`,
    `postId`
  )
VALUES
  (
    58,
    'hi everything is fine',
    0,
    '2025-10-30 13:40:24',
    '2025-10-30 13:40:24',
    48,
    57,
    55
  );
INSERT INTO
  `Comments` (
    `id`,
    `content`,
    `rating`,
    `createdAt`,
    `updatedAt`,
    `userId`,
    `commentId`,
    `postId`
  )
VALUES
  (
    59,
    NULL,
    0,
    '2025-10-30 13:41:08',
    '2025-10-30 13:41:14',
    NULL,
    NULL,
    55
  );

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
    NULL,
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
    NULL,
    2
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
    48,
    'like',
    'post',
    '2025-10-29 03:59:57',
    '2025-10-29 03:59:57',
    NULL,
    34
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
    52,
    'like',
    'post',
    '2025-10-29 17:46:27',
    '2025-10-29 17:46:27',
    48,
    34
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
    54,
    'dislike',
    'post',
    '2025-10-30 11:06:52',
    '2025-10-30 11:06:52',
    NULL,
    53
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
    55,
    'like',
    'post',
    '2025-10-30 11:06:54',
    '2025-10-30 11:06:54',
    NULL,
    52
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
    56,
    'like',
    'post',
    '2025-10-30 11:06:55',
    '2025-10-30 11:06:55',
    NULL,
    51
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
    57,
    'like',
    'post',
    '2025-10-30 11:06:57',
    '2025-10-30 11:06:57',
    NULL,
    50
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
    59,
    'dislike',
    'post',
    '2025-10-30 11:07:06',
    '2025-10-30 11:07:06',
    NULL,
    34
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
  (
    '2025-10-29 06:21:13',
    '2025-10-29 06:21:13',
    34,
    11
  );
INSERT INTO
  `PostCategories` (`createdAt`, `updatedAt`, `PostId`, `CategoryId`)
VALUES
  (
    '2025-10-29 23:37:27',
    '2025-10-29 23:37:27',
    50,
    10
  );
INSERT INTO
  `PostCategories` (`createdAt`, `updatedAt`, `PostId`, `CategoryId`)
VALUES
  (
    '2025-10-29 23:38:01',
    '2025-10-29 23:38:01',
    51,
    10
  );
INSERT INTO
  `PostCategories` (`createdAt`, `updatedAt`, `PostId`, `CategoryId`)
VALUES
  (
    '2025-10-29 23:38:33',
    '2025-10-29 23:38:33',
    52,
    11
  );
INSERT INTO
  `PostCategories` (`createdAt`, `updatedAt`, `PostId`, `CategoryId`)
VALUES
  (
    '2025-10-29 23:38:48',
    '2025-10-29 23:38:48',
    53,
    11
  );
INSERT INTO
  `PostCategories` (`createdAt`, `updatedAt`, `PostId`, `CategoryId`)
VALUES
  (
    '2025-10-30 13:39:49',
    '2025-10-30 13:39:49',
    55,
    12
  );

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
    34,
    'How Binary Search Trees Work (BST Explained)',
    'A deep dive into how binary search trees are built and traversed. Learn how insertion, deletion, and search operations work — with code examples in C and Python.',
    1,
    '2025-10-29 03:46:04',
    '2025-10-30 11:07:06',
    48,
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
    50,
    'Understanding Stack Operations',
    'A brief overview of how stack push and pop operations work, with examples in C.',
    1,
    '2025-10-29 23:37:27',
    '2025-10-30 11:06:57',
    48,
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
    51,
    'What’s the Difference Between BFS and DFS?',
    'An easy explanation of Breadth-First Search and Depth-First Search, with small visual examples.',
    1,
    '2025-10-29 23:38:01',
    '2025-10-30 11:06:55',
    48,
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
    52,
    'Pointers Explained in 3 Minutes',
    'Quick intro to pointers and memory addresses in C — with simple examples.',
    1,
    '2025-10-29 23:38:33',
    '2025-10-30 11:06:54',
    48,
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
    53,
    'Why Use malloc() Instead of Static Arrays?',
    'Short discussion on when and why dynamic memory allocation is better.',
    -1,
    '2025-10-29 23:38:48',
    '2025-10-30 11:06:52',
    48,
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
    55,
    'usoftestpost112',
    'usoftestpostusoftestpost112',
    0,
    '2025-10-30 13:38:27',
    '2025-10-30 13:39:49',
    52,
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
    276,
    'session',
    '335f93a1-69f2-44cc-a80d-842d946adcc7',
    '2025-10-31 11:02:08',
    NULL,
    '2025-10-30 11:07:18',
    '2025-10-30 11:07:18',
    48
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
    279,
    'verify',
    '75751486-00f3-4c65-8913-59da16b81c56',
    '2025-10-31 12:21:43',
    NULL,
    '2025-10-30 13:36:40',
    '2025-10-30 13:36:40',
    52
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
    280,
    'session',
    '41f959a9-8a06-459a-bb5d-e71d16d54d2e',
    '2025-10-31 12:21:43',
    NULL,
    '2025-10-30 13:36:52',
    '2025-10-30 13:36:52',
    52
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
    281,
    'session',
    'c3bcc521-6d64-423d-bec6-7c111a6cf7eb',
    '2025-10-31 12:21:43',
    NULL,
    '2025-10-30 13:39:13',
    '2025-10-30 13:39:13',
    48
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
    48,
    '1dponomarenko',
    '$2b$10$AVT2QlSsi9xHTKXy9eMn2./k9Vmf5jdcq5J52G7iPgE8PjVKuO12a',
    'alealeprivetiki',
    'denysponomarenko@example.com',
    1,
    'uploads/compressed/d/c/dc0f2f55-5c34-4218-8148-6b7c94be8e27.webp',
    129,
    'admin',
    '2025-10-28 14:46:32',
    '2025-10-30 13:40:24',
    1,
    NULL
  );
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
    52,
    'usoftest11',
    '$2b$10$jQmH3Og9U8iHFE0Ny02eZ.vmx3uO1L6pXionPOcQgoJU0c7DjvTHu',
    'Denys Ponomarenko',
    'denysponomarenko11@example.com',
    0,
    'uploads/avatars/default.jpg',
    9,
    'user',
    '2025-10-30 13:36:40',
    '2025-10-30 13:41:08',
    1,
    NULL
  );

/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
