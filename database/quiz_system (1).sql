-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 24, 2026 at 11:02 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `quiz_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_add_question`
--

CREATE TABLE `tbl_add_question` (
  `id` int(10) NOT NULL,
  `subject_name` varchar(50) NOT NULL,
  `question_no` int(50) NOT NULL,
  `question` varchar(500) NOT NULL,
  `option_A` varchar(100) NOT NULL,
  `option_B` varchar(100) NOT NULL,
  `option_C` varchar(100) NOT NULL,
  `option_D` varchar(100) NOT NULL,
  `correct_answer` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_add_question`
--

INSERT INTO `tbl_add_question` (`id`, `subject_name`, `question_no`, `question`, `option_A`, `option_B`, `option_C`, `option_D`, `correct_answer`) VALUES
(1, 'Python Programming Language', 1, 'Who is creator of Python ?', 'Dennis Ritchie', 'James Gosling', 'Guide Van Rossum', 'Bjarne Stroustrup', 'Guide Van Rossum'),
(2, 'Python Programming Language', 2, 'Which symbol is used for comments in Python ?', '//', '/**/', '#', '/', '#'),
(3, 'Python Programming Language', 3, 'Python is a level_____programming language ?', 'Low', 'Middle', 'High', 'Machine', 'High'),
(4, 'Python Programming Language', 4, 'It is necessary to declare variable types in Python ?', 'Yes', 'No', 'Sometimes', 'Only For Interger', 'No'),
(5, 'Python Programming Language', 5, 'Which function is used to display output in Python ?', 'output()', 'show()', 'print()', 'display()', 'print()'),
(6, 'Python Programming Language', 6, 'Which datatype is used to store whole number ? ', 'float', 'str', 'int', 'bool', 'int'),
(8, 'Python Programming Language', 7, 'Which datatype is used to store decimal number ?', 'int', 'float', 'char', 'long', 'float'),
(9, 'Python Programming Language', 8, 'How are string defined in Python ?', 'Using()', 'Using{}', 'Using single quotes (\'\') or double quotes (\" \")', 'Using<>', 'Using single quotes (\'\') or double quotes (\" \")'),
(10, 'Python Programming Language', 9, 'True And False belong to which data type.', 'Int', 'Float', 'String', 'Boolean', 'Boolean'),
(11, 'Python Programming Language', 10, 'Which brackets are used for list in Python ?', '()', '{}', '[]', '<>', '[]'),
(12, 'HTML & CSS', 1, 'What does HTML stand for ?', 'HyperText Markup language', 'High Text Machine Language', 'Hyper Tool Multi Language', 'Hyperlink Text Management Language', 'HyperText Markup language'),
(13, 'HTML & CSS', 2, 'Which tag is used to create a hyperlink ?', '<link>', '<href>', '<a>', '<hyper>', '<a>'),
(14, 'HTML & CSS', 3, 'Which tag is used to insert an image ?', '<image>', '<img>', '<src>', '<pic>', '<img>'),
(15, 'HTML & CSS', 4, 'Which attribute is used to provide an alternative text for images ?', 'title', 'src', 'alt', 'href', 'alt'),
(16, 'HTML & CSS', 5, 'Which section contain metadata in HTML ?', '<body>', '<head>', '<footer>', '<meta>', '<head>'),
(17, 'HTML & CSS', 6, 'Which property changes text color ?', 'text-color', 'color', 'font-color', 'text-style', 'color'),
(18, 'HTML & CSS', 7, 'Which HTML tag is used to define internal CSS ?', '<script>', '<css>', '<style>', '<link>', '<style>'),
(19, 'HTML & CSS', 8, 'How do you select an element with id \"demo\" ?', '.demo', 'demo', '#demo', '*demo', '#demo'),
(20, 'HTML & CSS', 9, 'Which property is used to make text bold ?', 'font-weight', 'font-style', 'text-bold', 'size', 'font-weight'),
(21, 'HTML & CSS', 10, 'Which property is used to add space outside border?', 'padding', 'spacing', 'margin', 'border-space', 'margin'),
(22, 'Java', 1, 'What Is Java ?', 'Programming Language', 'Operating System', 'Database', 'Browser', 'Programming Language'),
(23, 'Java', 2, 'Who Developer Java ?', 'Microsoft', 'Apple', 'Sun Microsystem', 'Google', 'Sun Microsystem'),
(24, 'Java', 3, 'Which keyword is used to create a class in Java ?', 'define', 'class', 'create', 'object', 'class'),
(25, 'Java', 4, 'Which method is the starting point of a Java program ?', 'start()', 'main()', 'run()', 'init()', 'main()'),
(26, 'Java', 5, 'Which symbol is used to end a statement in Java ?', ':', ';', '.', ',', ';'),
(27, 'Java', 6, 'Java is a ________ language ?', 'Object Oriented ', 'Procedural', 'Machine', 'Assembly', 'Object Oriented '),
(28, 'Java', 7, 'Which keyword is used to create an object in Java ?', 'create', 'new', 'object', 'make', 'new'),
(29, 'Java', 8, 'Which datatype is used to store whole numbers in Java ?', 'float', 'char', 'int', 'string', 'int'),
(30, 'Java', 9, 'Which company currently owns Java ?', 'IBM', 'Oracle', 'Microsoft', 'Apple', 'Oracle'),
(31, 'Java', 10, 'Which file extension is used for Java source file ?', '.java', '.class', '.js', '.py', '.java');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_add_subject`
--

CREATE TABLE `tbl_add_subject` (
  `id` int(10) NOT NULL,
  `subject_name` varchar(50) NOT NULL,
  `subject_status` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_add_subject`
--

INSERT INTO `tbl_add_subject` (`id`, `subject_name`, `subject_status`) VALUES
(6, 'HTML & CSS', 'active'),
(9, 'Java', 'active'),
(10, 'Python Programming Language', 'active'),
(11, 'Python Programming Language', 'active'),
(12, 'python', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_admin_register`
--

CREATE TABLE `tbl_admin_register` (
  `id` int(10) NOT NULL,
  `admin_name` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `phone_number` bigint(10) NOT NULL,
  `address` varchar(200) NOT NULL,
  `password` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_admin_register`
--

INSERT INTO `tbl_admin_register` (`id`, `admin_name`, `email`, `phone_number`, `address`, `password`) VALUES
(1, 'Reshma Vinayak Gorule', 'reshma@gmail.com', 3214569578, 'A/P Vardage Tal-Gadhinglaj,', 'reshma'),
(2, 'Vinayak Prashant Gorule', 'vinayak@gmail.com', 9185672458, 'A/P Harli Tal-Gadhinglaj,', 'vinayak'),
(3, 'Saanvi Sanjay Kesarkar', 'saanvi@gmail.com', 3416584651, 'Market Yard, Gadhinglaj', 'saanvi');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_choose_subject`
--

CREATE TABLE `tbl_choose_subject` (
  `id` int(10) NOT NULL,
  `subject_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_exam_result`
--

CREATE TABLE `tbl_exam_result` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `subject_name` varchar(50) DEFAULT NULL,
  `marks` int(11) DEFAULT NULL,
  `total_questions` int(11) DEFAULT NULL,
  `exam_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_exam_result`
--

INSERT INTO `tbl_exam_result` (`id`, `user_id`, `name`, `subject_name`, `marks`, `total_questions`, `exam_date`) VALUES
(1, 3, '', 'Python Programming Language', 10, 10, '2026-03-13 19:56:05'),
(2, 4, '', 'HTML & CSS', 9, 10, '2026-03-13 20:40:51'),
(3, 5, '', 'Python Programming Language', 10, 10, '2026-03-14 13:03:19'),
(4, 5, '', 'HTML & CSS', 10, 10, '2026-03-14 13:04:32'),
(5, 5, '', 'Java', 12, 10, '2026-03-14 13:07:05'),
(6, 6, '', 'Python Programming Language', 10, 10, '2026-03-16 15:56:58'),
(7, 6, '', 'HTML & CSS', 15, 10, '2026-03-16 16:01:44'),
(8, 6, '', 'Java', 10, 10, '2026-03-16 16:03:05'),
(10, 3, '', 'HTML & CSS', 9, 10, '2026-03-16 16:30:38'),
(11, 12, '', 'Python Programming Language', 8, 10, '2026-03-17 22:56:30'),
(12, 12, '', 'HTML & CSS', 8, 10, '2026-03-17 22:57:19'),
(13, 12, '', 'Java', 9, 10, '2026-03-17 22:58:29'),
(14, 10, '', 'Python Programming Language', 6, 10, '2026-03-18 11:00:42'),
(15, 13, '', 'Python Programming Language', 9, 10, '2026-03-18 18:54:33'),
(16, 10, '', 'HTML & CSS', 3, 10, '2026-03-23 20:23:11');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_feedback`
--

CREATE TABLE `tbl_feedback` (
  `id` int(10) NOT NULL,
  `student_name` varchar(50) NOT NULL,
  `subject_name` varchar(50) NOT NULL,
  `rating` varchar(100) NOT NULL,
  `comment` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_feedback`
--

INSERT INTO `tbl_feedback` (`id`, `student_name`, `subject_name`, `rating`, `comment`) VALUES
(0, 'Priyanka Mahadev Yesare', 'HTML & CSS', '*****', 'The Quiz helped me improve my knowledge of HTML & CSS .');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_result`
--

CREATE TABLE `tbl_result` (
  `id` int(10) NOT NULL,
  `subject_name` varchar(50) NOT NULL,
  `total_correct_answer` varchar(200) NOT NULL,
  `total_marks` int(100) NOT NULL,
  `percentage` float NOT NULL,
  `date` date NOT NULL,
  `result_p_f` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_solve_question`
--

CREATE TABLE `tbl_solve_question` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `subject_name` varchar(50) DEFAULT NULL,
  `question_id` int(11) DEFAULT NULL,
  `user_answer` varchar(10) DEFAULT NULL,
  `correct_answer` varchar(10) DEFAULT NULL,
  `result` varchar(10) DEFAULT NULL,
  `exam_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_solve_question`
--

INSERT INTO `tbl_solve_question` (`id`, `user_id`, `subject_name`, `question_id`, `user_answer`, `correct_answer`, `result`, `exam_date`) VALUES
(1, 3, 'Python Programming Language', 1, 'Guide Van ', 'Guide Van ', 'Correct', '2026-03-13 19:55:03'),
(2, 3, 'Python Programming Language', 2, '#', '#', 'Correct', '2026-03-13 19:55:06'),
(3, 3, 'Python Programming Language', 3, 'High', 'High', 'Correct', '2026-03-13 19:55:09'),
(4, 3, 'Python Programming Language', 4, 'No', 'No', 'Correct', '2026-03-13 19:55:12'),
(5, 3, 'Python Programming Language', 5, 'print()', 'print()', 'Correct', '2026-03-13 19:55:17'),
(6, 3, 'Python Programming Language', 6, 'int', 'int', 'Correct', '2026-03-13 19:55:38'),
(7, 3, 'Python Programming Language', 8, 'float', 'float', 'Correct', '2026-03-13 19:55:47'),
(8, 3, 'Python Programming Language', 9, 'Using sing', 'Using sing', 'Correct', '2026-03-13 19:55:51'),
(9, 3, 'Python Programming Language', 10, 'Boolean', 'Boolean', 'Correct', '2026-03-13 19:55:59'),
(10, 3, 'Python Programming Language', 11, '[]', '[]', 'Correct', '2026-03-13 19:56:04'),
(11, 4, 'HTML & CSS', 12, 'HyperText ', 'HyperText ', 'Correct', '2026-03-13 20:39:39'),
(12, 4, 'HTML & CSS', 13, '<a>', '<a>', 'Correct', '2026-03-13 20:39:47'),
(13, 4, 'HTML & CSS', 14, '<img>', '<img>', 'Correct', '2026-03-13 20:39:52'),
(14, 4, 'HTML & CSS', 15, 'alt', 'alt', 'Correct', '2026-03-13 20:39:59'),
(15, 4, 'HTML & CSS', 16, '<head>', '<head>', 'Correct', '2026-03-13 20:40:05'),
(16, 4, 'HTML & CSS', 17, 'color', 'color', 'Correct', '2026-03-13 20:40:13'),
(17, 4, 'HTML & CSS', 18, '<style>', '<style>', 'Correct', '2026-03-13 20:40:32'),
(18, 4, 'HTML & CSS', 19, '#demo', '#demo', 'Correct', '2026-03-13 20:40:36'),
(19, 4, 'HTML & CSS', 20, 'text-bold', 'font-weigh', 'Wrong', '2026-03-13 20:40:41'),
(20, 4, 'HTML & CSS', 21, 'margin', 'margin', 'Correct', '2026-03-13 20:40:50'),
(21, 4, 'Python Programming Language', 1, 'Guide Van ', 'Guide Van ', 'Correct', '2026-03-13 21:09:20'),
(22, 5, 'Python Programming Language', 1, 'Guide Van ', 'Guide Van ', 'Correct', '2026-03-14 13:02:50'),
(23, 5, 'Python Programming Language', 2, '#', '#', 'Correct', '2026-03-14 13:02:53'),
(24, 5, 'Python Programming Language', 3, 'High', 'High', 'Correct', '2026-03-14 13:02:56'),
(25, 5, 'Python Programming Language', 4, 'No', 'No', 'Correct', '2026-03-14 13:03:00'),
(26, 5, 'Python Programming Language', 5, 'print()', 'print()', 'Correct', '2026-03-14 13:03:03'),
(27, 5, 'Python Programming Language', 6, 'int', 'int', 'Correct', '2026-03-14 13:03:06'),
(28, 5, 'Python Programming Language', 8, 'float', 'float', 'Correct', '2026-03-14 13:03:08'),
(29, 5, 'Python Programming Language', 9, 'Using sing', 'Using sing', 'Correct', '2026-03-14 13:03:10'),
(30, 5, 'Python Programming Language', 10, 'Boolean', 'Boolean', 'Correct', '2026-03-14 13:03:14'),
(31, 5, 'Python Programming Language', 11, '[]', '[]', 'Correct', '2026-03-14 13:03:17'),
(32, 5, 'HTML & CSS', 12, 'HyperText ', 'HyperText ', 'Correct', '2026-03-14 13:03:36'),
(33, 5, 'HTML & CSS', 13, '<a>', '<a>', 'Correct', '2026-03-14 13:03:40'),
(34, 5, 'HTML & CSS', 14, '<img>', '<img>', 'Correct', '2026-03-14 13:03:45'),
(35, 5, 'HTML & CSS', 15, 'alt', 'alt', 'Correct', '2026-03-14 13:03:50'),
(36, 5, 'HTML & CSS', 16, '<head>', '<head>', 'Correct', '2026-03-14 13:03:55'),
(37, 5, 'HTML & CSS', 17, 'color', 'color', 'Correct', '2026-03-14 13:03:58'),
(38, 5, 'HTML & CSS', 18, '<style>', '<style>', 'Correct', '2026-03-14 13:04:08'),
(39, 5, 'HTML & CSS', 19, '#demo', '#demo', 'Correct', '2026-03-14 13:04:11'),
(40, 5, 'HTML & CSS', 20, 'font-weigh', 'font-weigh', 'Correct', '2026-03-14 13:04:19'),
(41, 5, 'HTML & CSS', 21, 'margin', 'margin', 'Correct', '2026-03-14 13:04:30'),
(42, 5, 'Java', 22, 'Programmin', 'Programmin', 'Correct', '2026-03-14 13:05:14'),
(43, 5, 'Java', 23, 'Sun Micros', 'Sun Micros', 'Correct', '2026-03-14 13:05:19'),
(44, 5, 'Java', 24, 'class', 'class', 'Correct', '2026-03-14 13:05:23'),
(45, 5, 'Java', 22, 'Operating ', 'Programmin', 'Wrong', '2026-03-14 13:06:31'),
(46, 5, 'Java', 23, 'Sun Micros', 'Sun Micros', 'Correct', '2026-03-14 13:06:34'),
(47, 5, 'Java', 24, 'class', 'class', 'Correct', '2026-03-14 13:06:37'),
(48, 5, 'Java', 25, 'main()', 'main()', 'Correct', '2026-03-14 13:06:41'),
(49, 5, 'Java', 26, ';', ';', 'Correct', '2026-03-14 13:06:45'),
(50, 5, 'Java', 27, 'Object Ori', 'Object Ori', 'Correct', '2026-03-14 13:06:48'),
(51, 5, 'Java', 28, 'new', 'new', 'Correct', '2026-03-14 13:06:52'),
(52, 5, 'Java', 29, 'int', 'int', 'Correct', '2026-03-14 13:06:57'),
(53, 5, 'Java', 30, 'Oracle', 'Oracle', 'Correct', '2026-03-14 13:07:00'),
(54, 5, 'Java', 31, '.java', '.java', 'Correct', '2026-03-14 13:07:04'),
(55, 6, 'Python Programming Language', 1, 'Guide Van ', 'Guide Van ', 'Correct', '2026-03-16 15:56:19'),
(56, 6, 'Python Programming Language', 2, '#', '#', 'Correct', '2026-03-16 15:56:22'),
(57, 6, 'Python Programming Language', 3, 'High', 'High', 'Correct', '2026-03-16 15:56:25'),
(58, 6, 'Python Programming Language', 4, 'No', 'No', 'Correct', '2026-03-16 15:56:28'),
(59, 6, 'Python Programming Language', 5, 'print()', 'print()', 'Correct', '2026-03-16 15:56:31'),
(60, 6, 'Python Programming Language', 6, 'int', 'int', 'Correct', '2026-03-16 15:56:38'),
(61, 6, 'Python Programming Language', 8, 'float', 'float', 'Correct', '2026-03-16 15:56:44'),
(62, 6, 'Python Programming Language', 9, 'Using sing', 'Using sing', 'Correct', '2026-03-16 15:56:47'),
(63, 6, 'Python Programming Language', 10, 'Boolean', 'Boolean', 'Correct', '2026-03-16 15:56:51'),
(64, 6, 'Python Programming Language', 11, '[]', '[]', 'Correct', '2026-03-16 15:56:55'),
(65, 6, 'HTML & CSS', 12, 'HyperText ', 'HyperText ', 'Correct', '2026-03-16 15:59:53'),
(66, 6, 'HTML & CSS', 13, '<href>', '<a>', 'Wrong', '2026-03-16 15:59:59'),
(67, 6, 'HTML & CSS', 14, '<src>', '<img>', 'Wrong', '2026-03-16 16:00:04'),
(68, 6, 'HTML & CSS', 15, 'alt', 'alt', 'Correct', '2026-03-16 16:00:12'),
(69, 6, 'HTML & CSS', 16, '<head>', '<head>', 'Correct', '2026-03-16 16:00:15'),
(70, 6, 'HTML & CSS', 17, 'color', 'color', 'Correct', '2026-03-16 16:00:18'),
(71, 6, 'HTML & CSS', 18, '<style>', '<style>', 'Correct', '2026-03-16 16:00:21'),
(72, 6, 'HTML & CSS', 19, '#demo', '#demo', 'Correct', '2026-03-16 16:00:26'),
(73, 6, 'HTML & CSS', 20, 'font-style', 'font-weigh', 'Wrong', '2026-03-16 16:00:31'),
(74, 6, 'HTML & CSS', 21, 'margin', 'margin', 'Correct', '2026-03-16 16:00:35'),
(75, 6, 'HTML & CSS', 12, 'HyperText ', 'HyperText ', 'Correct', '2026-03-16 16:00:58'),
(76, 6, 'HTML & CSS', 13, '<a>', '<a>', 'Correct', '2026-03-16 16:01:01'),
(77, 6, 'HTML & CSS', 14, '<img>', '<img>', 'Correct', '2026-03-16 16:01:04'),
(78, 6, 'HTML & CSS', 15, 'alt', 'alt', 'Correct', '2026-03-16 16:01:08'),
(79, 6, 'HTML & CSS', 16, '<head>', '<head>', 'Correct', '2026-03-16 16:01:11'),
(80, 6, 'HTML & CSS', 17, 'color', 'color', 'Correct', '2026-03-16 16:01:14'),
(81, 6, 'HTML & CSS', 18, '<style>', '<style>', 'Correct', '2026-03-16 16:01:17'),
(82, 6, 'HTML & CSS', 19, 'demo', '#demo', 'Wrong', '2026-03-16 16:01:19'),
(83, 6, 'HTML & CSS', 20, 'font-style', 'font-weigh', 'Wrong', '2026-03-16 16:01:21'),
(84, 6, 'HTML & CSS', 21, 'margin', 'margin', 'Correct', '2026-03-16 16:01:26'),
(85, 6, 'Java', 22, 'Programmin', 'Programmin', 'Correct', '2026-03-16 16:02:14'),
(86, 6, 'Java', 23, 'Sun Micros', 'Sun Micros', 'Correct', '2026-03-16 16:02:20'),
(87, 6, 'Java', 24, 'class', 'class', 'Correct', '2026-03-16 16:02:23'),
(88, 6, 'Java', 25, 'main()', 'main()', 'Correct', '2026-03-16 16:02:28'),
(89, 6, 'Java', 26, ';', ';', 'Correct', '2026-03-16 16:02:30'),
(90, 6, 'Java', 27, 'Object Ori', 'Object Ori', 'Correct', '2026-03-16 16:02:33'),
(91, 6, 'Java', 28, 'new', 'new', 'Correct', '2026-03-16 16:02:36'),
(92, 6, 'Java', 29, 'int', 'int', 'Correct', '2026-03-16 16:02:44'),
(93, 6, 'Java', 30, 'Oracle', 'Oracle', 'Correct', '2026-03-16 16:02:51'),
(94, 6, 'Java', 31, '.java', '.java', 'Correct', '2026-03-16 16:03:04'),
(95, 3, 'HTML & CSS', 12, 'HyperText ', 'HyperText ', 'Correct', '2026-03-16 16:30:06'),
(96, 3, 'HTML & CSS', 13, '<href>', '<a>', 'Wrong', '2026-03-16 16:30:10'),
(97, 3, 'HTML & CSS', 14, '<img>', '<img>', 'Correct', '2026-03-16 16:30:12'),
(98, 3, 'HTML & CSS', 15, 'alt', 'alt', 'Correct', '2026-03-16 16:30:18'),
(99, 3, 'HTML & CSS', 16, '<head>', '<head>', 'Correct', '2026-03-16 16:30:20'),
(100, 3, 'HTML & CSS', 17, 'color', 'color', 'Correct', '2026-03-16 16:30:24'),
(101, 3, 'HTML & CSS', 18, '<style>', '<style>', 'Correct', '2026-03-16 16:30:27'),
(102, 3, 'HTML & CSS', 19, '#demo', '#demo', 'Correct', '2026-03-16 16:30:30'),
(103, 3, 'HTML & CSS', 20, 'font-weigh', 'font-weigh', 'Correct', '2026-03-16 16:30:32'),
(104, 3, 'HTML & CSS', 21, 'margin', 'margin', 'Correct', '2026-03-16 16:30:35'),
(105, 12, 'Python Programming Language', 1, 'Guide Van ', 'Guide Van ', 'Correct', '2026-03-17 22:55:59'),
(106, 12, 'Python Programming Language', 2, '#', '#', 'Correct', '2026-03-17 22:56:01'),
(107, 12, 'Python Programming Language', 4, 'Sometimes', 'No', 'Wrong', '2026-03-17 22:56:06'),
(108, 12, 'Python Programming Language', 5, 'print()', 'print()', 'Correct', '2026-03-17 22:56:09'),
(109, 12, 'Python Programming Language', 6, 'int', 'int', 'Correct', '2026-03-17 22:56:14'),
(110, 12, 'Python Programming Language', 8, 'float', 'float', 'Correct', '2026-03-17 22:56:17'),
(111, 12, 'Python Programming Language', 9, 'Using sing', 'Using sing', 'Correct', '2026-03-17 22:56:21'),
(112, 12, 'Python Programming Language', 10, 'Boolean', 'Boolean', 'Correct', '2026-03-17 22:56:25'),
(113, 12, 'Python Programming Language', 11, '[]', '[]', 'Correct', '2026-03-17 22:56:27'),
(114, 12, 'HTML & CSS', 12, 'HyperText ', 'HyperText ', 'Correct', '2026-03-17 22:56:43'),
(115, 12, 'HTML & CSS', 13, '<a>', '<a>', 'Correct', '2026-03-17 22:56:47'),
(116, 12, 'HTML & CSS', 14, '<img>', '<img>', 'Correct', '2026-03-17 22:56:50'),
(117, 12, 'HTML & CSS', 15, 'alt', 'alt', 'Correct', '2026-03-17 22:56:54'),
(118, 12, 'HTML & CSS', 16, '<head>', '<head>', 'Correct', '2026-03-17 22:56:58'),
(119, 12, 'HTML & CSS', 17, 'color', 'color', 'Correct', '2026-03-17 22:57:01'),
(120, 12, 'HTML & CSS', 18, '<style>', '<style>', 'Correct', '2026-03-17 22:57:05'),
(121, 12, 'HTML & CSS', 19, 'demo', '#demo', 'Wrong', '2026-03-17 22:57:10'),
(122, 12, 'HTML & CSS', 20, 'text-bold', 'font-weigh', 'Wrong', '2026-03-17 22:57:13'),
(123, 12, 'HTML & CSS', 21, 'margin', 'margin', 'Correct', '2026-03-17 22:57:18'),
(124, 12, 'Java', 22, 'Programmin', 'Programmin', 'Correct', '2026-03-17 22:57:28'),
(125, 12, 'Java', 23, 'Sun Micros', 'Sun Micros', 'Correct', '2026-03-17 22:57:33'),
(126, 12, 'Java', 24, 'class', 'class', 'Correct', '2026-03-17 22:57:36'),
(127, 12, 'Java', 25, 'main()', 'main()', 'Correct', '2026-03-17 22:57:42'),
(128, 12, 'Java', 26, ';', ';', 'Correct', '2026-03-17 22:57:44'),
(129, 12, 'Java', 27, 'Object Ori', 'Object Ori', 'Correct', '2026-03-17 22:57:48'),
(130, 12, 'Java', 28, 'new', 'new', 'Correct', '2026-03-17 22:57:52'),
(131, 12, 'Java', 29, 'float', 'int', 'Wrong', '2026-03-17 22:58:18'),
(132, 12, 'Java', 30, 'Oracle', 'Oracle', 'Correct', '2026-03-17 22:58:22'),
(133, 12, 'Java', 31, '.java', '.java', 'Correct', '2026-03-17 22:58:27'),
(134, 10, 'Python Programming Language', 1, 'Guide Van ', 'Guide Van ', 'Correct', '2026-03-18 11:00:16'),
(135, 10, 'Python Programming Language', 2, '#', '#', 'Correct', '2026-03-18 11:00:19'),
(136, 10, 'Python Programming Language', 3, 'Middle', 'High', 'Wrong', '2026-03-18 11:00:22'),
(137, 10, 'Python Programming Language', 4, 'Only For I', 'No', 'Wrong', '2026-03-18 11:00:25'),
(138, 10, 'Python Programming Language', 5, 'print()', 'print()', 'Correct', '2026-03-18 11:00:28'),
(139, 10, 'Python Programming Language', 8, 'int', 'float', 'Wrong', '2026-03-18 11:00:32'),
(140, 10, 'Python Programming Language', 9, 'Using sing', 'Using sing', 'Correct', '2026-03-18 11:00:35'),
(141, 10, 'Python Programming Language', 10, 'Boolean', 'Boolean', 'Correct', '2026-03-18 11:00:38'),
(142, 10, 'Python Programming Language', 11, '[]', '[]', 'Correct', '2026-03-18 11:00:40'),
(143, 13, 'Python Programming Language', 1, 'Guide Van ', 'Guide Van ', 'Correct', '2026-03-18 18:53:51'),
(144, 13, 'Python Programming Language', 2, '#', '#', 'Correct', '2026-03-18 18:53:55'),
(145, 13, 'Python Programming Language', 3, 'High', 'High', 'Correct', '2026-03-18 18:54:01'),
(146, 13, 'Python Programming Language', 4, 'Sometimes', 'No', 'Wrong', '2026-03-18 18:54:06'),
(147, 13, 'Python Programming Language', 5, 'print()', 'print()', 'Correct', '2026-03-18 18:54:12'),
(148, 13, 'Python Programming Language', 6, 'int', 'int', 'Correct', '2026-03-18 18:54:15'),
(149, 13, 'Python Programming Language', 8, 'float', 'float', 'Correct', '2026-03-18 18:54:18'),
(150, 13, 'Python Programming Language', 9, 'Using sing', 'Using sing', 'Correct', '2026-03-18 18:54:22'),
(151, 13, 'Python Programming Language', 10, 'Boolean', 'Boolean', 'Correct', '2026-03-18 18:54:27'),
(152, 13, 'Python Programming Language', 11, '[]', '[]', 'Correct', '2026-03-18 18:54:30'),
(153, 10, 'HTML & CSS', 12, 'HyperText ', 'HyperText ', 'Correct', '2026-03-23 20:22:29'),
(154, 10, 'HTML & CSS', 13, '<href>', '<a>', 'Wrong', '2026-03-23 20:22:34'),
(155, 10, 'HTML & CSS', 14, '<img>', '<img>', 'Correct', '2026-03-23 20:22:38'),
(156, 10, 'HTML & CSS', 15, 'title', 'alt', 'Wrong', '2026-03-23 20:22:41'),
(157, 10, 'HTML & CSS', 16, '<head>', '<head>', 'Correct', '2026-03-23 20:22:46'),
(158, 10, 'HTML & CSS', 18, '<css>', '<style>', 'Wrong', '2026-03-23 20:22:54'),
(159, 10, 'HTML & CSS', 19, 'demo', '#demo', 'Wrong', '2026-03-23 20:22:59'),
(160, 10, 'HTML & CSS', 20, 'text-bold', 'font-weigh', 'Wrong', '2026-03-23 20:23:04'),
(161, 10, 'HTML & CSS', 21, 'spacing', 'margin', 'Wrong', '2026-03-23 20:23:07');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_student_profile`
--

CREATE TABLE `tbl_student_profile` (
  `id` int(10) NOT NULL,
  `user_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone_number` bigint(10) NOT NULL,
  `address` varchar(200) NOT NULL,
  `password` varchar(10) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `department` varchar(50) NOT NULL,
  `class` varchar(50) NOT NULL,
  `DOB` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_user_register`
--

CREATE TABLE `tbl_user_register` (
  `id` int(10) NOT NULL,
  `user_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone_number` bigint(10) NOT NULL,
  `mother_name` varchar(50) NOT NULL,
  `address` varchar(200) NOT NULL,
  `password` varchar(10) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `prn_no` int(10) NOT NULL,
  `seat_no` int(10) NOT NULL,
  `department` varchar(100) NOT NULL,
  `class` varchar(50) NOT NULL,
  `DOB` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_user_register`
--

INSERT INTO `tbl_user_register` (`id`, `user_name`, `email`, `phone_number`, `mother_name`, `address`, `password`, `gender`, `prn_no`, `seat_no`, `department`, `class`, `DOB`) VALUES
(12, 'Pooja Vijay Patil', 'pooja@gmail.com', 9099610703, 'Sonal Vijay Patil', 'A/P Shendri, Tal-Gadhinglaj', 'pooja', 'Female', 2023132565, 1002, 'PGDCA Post Graduate Diploma in Computer Sciencce', 'Last Year', '2026-03-11');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_add_question`
--
ALTER TABLE `tbl_add_question`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_add_subject`
--
ALTER TABLE `tbl_add_subject`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_admin_register`
--
ALTER TABLE `tbl_admin_register`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_choose_subject`
--
ALTER TABLE `tbl_choose_subject`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_exam_result`
--
ALTER TABLE `tbl_exam_result`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_result`
--
ALTER TABLE `tbl_result`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_solve_question`
--
ALTER TABLE `tbl_solve_question`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_student_profile`
--
ALTER TABLE `tbl_student_profile`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`,`phone_number`,`password`);

--
-- Indexes for table `tbl_user_register`
--
ALTER TABLE `tbl_user_register`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`,`phone_number`,`password`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_add_question`
--
ALTER TABLE `tbl_add_question`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `tbl_add_subject`
--
ALTER TABLE `tbl_add_subject`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tbl_admin_register`
--
ALTER TABLE `tbl_admin_register`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_choose_subject`
--
ALTER TABLE `tbl_choose_subject`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_exam_result`
--
ALTER TABLE `tbl_exam_result`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `tbl_solve_question`
--
ALTER TABLE `tbl_solve_question`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=162;

--
-- AUTO_INCREMENT for table `tbl_user_register`
--
ALTER TABLE `tbl_user_register`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
