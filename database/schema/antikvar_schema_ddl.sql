/* Antikvar db schema generated from https://dbdiagram.io/d/antikvar-6b19c93138ba53cc974b4e85 
*/
CREATE TABLE `bk_book` (
  `id` integer UNIQUE PRIMARY KEY NOT NULL COMMENT 'generated',
  `author` varchar(256) NOT NULL,
  `title` varchar(256) NOT NULL,
  `sub_title` varchar(256),
  `release_year` integer,
  `release_location` varchar(100),
  `publisher` varchar(100) NOT NULL,
  `series_title` varchar(100),
  `binding` varchar(12),
  `subject` varchar(256) NOT NULL,
  `note` varchar(100),
  `state` varchar(100) NOT NULL,
  `autographed` bool NOT NULL,
  `covered` bool NOT NULL,
  `language` varchar(20) NOT NULL,
  `pages` integer NOT NULL,
  `price` integer NOT NULL,
  `stock` integer NOT NULL,
  `stock_location` varchar(100),
  `isbn` varchar(100),
  `creation` datetime,
  `last_modified` datetime
);

CREATE TABLE `bk_category` (
  `id` integer UNIQUE PRIMARY KEY NOT NULL COMMENT 'generated',
  `subject` varchar(80)
);

CREATE TABLE `bk_book_category` (
  `bk_book_id` integer NOT NULL COMMENT 'referces the book',
  `bk_category_id` integer NOT NULL COMMENT 'references the book''s category'
);

CREATE TABLE `bk_photo` (
  `id` integer UNIQUE PRIMARY KEY NOT NULL COMMENT 'generated',
  `filename` varchar(256) UNIQUE NOT NULL COMMENT 'photo''s relative file path'
);

CREATE TABLE `bk_book_photo` (
  `bk_book_id` integer NOT NULL COMMENT 'one book can have 1 or many photos',
  `bk_photo_id` integer UNIQUE NOT NULL COMMENT 'one photo is unique to one book'
);

ALTER TABLE `bk_book_category` ADD FOREIGN KEY (`bk_book_id`) REFERENCES `bk_book` (`id`);

ALTER TABLE `bk_book_category` ADD FOREIGN KEY (`bk_category_id`) REFERENCES `bk_category` (`id`);

ALTER TABLE `bk_book_photo` ADD FOREIGN KEY (`bk_book_id`) REFERENCES `bk_book` (`id`);

ALTER TABLE `bk_book_photo` ADD FOREIGN KEY (`bk_photo_id`) REFERENCES `bk_photo` (`id`);
