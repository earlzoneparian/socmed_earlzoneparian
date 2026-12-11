SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

CREATE TABLE `account` (
  `aid` int(11) NOT NULL,
  `email` varchar(128) NOT NULL,
  `firstname` varchar(128) NOT NULL,
  `lastname` varchar(128) NOT NULL,
  `password` varchar(512) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `account` (`aid`, `email`, `firstname`, `lastname`, `password`) VALUES
(1, 'earlzoneparian@gmail.com', 'earlzone', 'parian', '123456'),
(2, 'earlzoneparian1@gmail.com', 'earlzone1', 'parian', '123456'),
(3, 'earlzoneparian2@gmail.com', 'earlzone2', 'parian', '123456'),
(4, 'earlzoneparian3@gmail.com', 'earlzone3', 'parian', '123456'),
(5, 'earlzoneparian4@gmail.com', 'earlzone4', 'parian', '123456'),
(6, 'earlzoneparian5@gmail.com', 'earlzone5', 'parian', '123456');

CREATE TABLE `post` (
  `pid` int(11) NOT NULL,
  `aid` int(11) NOT NULL,
  `content` text NOT NULL,
  `post_date` date NOT NULL,
  `post_time` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `post` (`pid`, `aid`, `content`, `post_date`, `post_time`) VALUES
(1, 2, 'test\r\n', '2026-12-11', '13:53:19'),
(2, 2, 'test2\r\n', '2026-12-11', '14:04:02');

ALTER TABLE `account`
  ADD PRIMARY KEY (`aid`);

ALTER TABLE `post`
  ADD PRIMARY KEY (`pid`);

ALTER TABLE `account`
  MODIFY `aid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

ALTER TABLE `post`
  MODIFY `pid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;
