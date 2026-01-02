-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 18, 2025 at 12:14 PM
-- Server version: 5.7.23-23
-- PHP Version: 8.1.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `csismxq9_task_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `assigned_tasks`
--

CREATE TABLE `assigned_tasks` (
  `id` int(11) NOT NULL,
  `assigned_by_user_id` int(11) DEFAULT NULL,
  `assigned_to_user_id` int(11) DEFAULT NULL,
  `assigned_to_email` varchar(100) DEFAULT NULL,
  `task_name` varchar(255) NOT NULL,
  `task_description` text,
  `due_date` date DEFAULT NULL,
  `status` enum('Pending','Ongoing','In Progress','Completed','Blocked') DEFAULT 'Pending',
  `project_id` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `date_assigned` datetime DEFAULT CURRENT_TIMESTAMP,
  `time_assigned` datetime DEFAULT CURRENT_TIMESTAMP,
  `department` enum('Digital','Graphics','Sales','Developer') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `assigned_tasks`
--

INSERT INTO `assigned_tasks` (`id`, `assigned_by_user_id`, `assigned_to_user_id`, `assigned_to_email`, `task_name`, `task_description`, `due_date`, `status`, `project_id`, `created_at`, `date_assigned`, `time_assigned`, `department`) VALUES
(2, 1, 2, 'rohitcsism@gmail.com', 'Hjbvhvhg', 'hjvhgvvc', '2025-11-11', 'Pending', 1, '2025-11-11 16:30:28', '2025-11-11 00:00:00', '2025-11-11 16:30:28', 'Developer'),
(3, 2, 7, 'pricsism@gmail.com', 'Design', 'design the frontend', '2025-11-21', 'In Progress', 9, '2025-11-14 13:52:06', '2025-11-14 00:00:00', '2025-11-14 13:52:06', 'Developer'),
(5, 2, 8, 'prateek@gmail.com', 'Csism Website Image Edit', 'Bhushan sir image upload it', '2025-11-17', 'Completed', NULL, '2025-11-17 12:05:05', '2025-11-17 00:00:00', '2025-11-17 12:05:05', 'Developer'),
(6, 2, 9, 'ankursingh@csismtechnologies.com', 'Upload Xyz', 'sdfsfsdf d', '2025-11-17', 'Ongoing', 13, '2025-11-17 12:10:55', '2025-11-17 00:00:00', '2025-11-17 12:10:55', 'Developer'),
(7, 2, 7, 'pricsism@gmail.com', 'Upload Xyz', 'sdfsfsdf d', '2025-11-17', 'Ongoing', 13, '2025-11-17 12:10:59', '2025-11-17 00:00:00', '2025-11-17 12:10:59', 'Developer');

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `project_head_id` int(11) DEFAULT NULL,
  `deadline_date` date DEFAULT NULL,
  `department` varchar(255) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Ongoing'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`id`, `name`, `description`, `created_at`, `project_head_id`, `deadline_date`, `department`, `status`) VALUES
(1, 'Insurance Project', 'nooo', '2025-11-06 18:30:00', 2, '2025-11-21', 'Developer', 'Completed'),
(9, 'Developer Project', 'trtgrh', '2025-11-11 18:30:00', 2, '2025-11-25', 'Developer', 'Ongoing'),
(11, 'Fertilizer Prediction System', '4ejrnekjew4rwe4', '2025-11-11 18:30:00', 2, '2025-11-28', 'Developer', 'Ongoing'),
(12, 'Sales Project', 'Find a new dev project', '2025-11-13 18:30:00', 3, '2025-11-25', 'Sales', 'Ongoing'),
(13, 'Task Mangmgt', 'LAVAD LsN', '2025-11-16 18:30:00', 2, '2025-11-27', 'Developer', 'Ongoing');

-- --------------------------------------------------------

--
-- Table structure for table `submitted_tasks`
--

CREATE TABLE `submitted_tasks` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `task_description` text NOT NULL,
  `status` varchar(50) DEFAULT NULL,
  `attachment` varchar(255) DEFAULT NULL,
  `ai_summary` text,
  `assigned_task_id` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `submitted_tasks`
--

INSERT INTO `submitted_tasks` (`id`, `user_id`, `task_description`, `status`, `attachment`, `ai_summary`, `assigned_task_id`, `created_at`) VALUES
(1, 7, '<p>I want tasks</p>', 'Ongoing', NULL, 'The user is requesting tasks.', NULL, '2025-11-13 13:47:47'),
(2, 7, '<p>I am going to create frontend for a website using react.</p>', 'Ongoing', NULL, 'The user is planning to develop a frontend for a website using React.', NULL, '2025-11-13 17:53:21'),
(3, 2, '<p>I am going to do something new. watch for me</p>', 'Ongoing', 'in-product.jpeg', 'The user is going to try something new, asking others to watch out for their progress.', NULL, '2025-11-15 11:42:02'),
(4, 3, '<p>I am going to find a project till this week</p>', 'Ongoing', NULL, 'The individual intends to finalize a project by the end of the current week.', NULL, '2025-11-15 17:05:14'),
(5, 7, '<p>I am going to present a demo of my work on task management.</p>', 'Ongoing', NULL, 'A demo will be presented showcasing work on task management.', NULL, '2025-11-17 11:11:26'),
(6, 8, '<p>uploaded</p>', 'Completed', NULL, 'An item has been uploaded.', 5, '2025-11-17 12:07:44'),
(7, 9, '<p>added and uploaded</p>', 'Ongoing', NULL, 'A file has been added and uploaded.', 6, '2025-11-17 12:14:27'),
(8, 7, '<p>yes done</p>', 'Ongoing', NULL, 'The task has been completed.', 7, '2025-11-17 12:14:27');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `role` enum('superadmin','admin','employee','intern') DEFAULT NULL,
  `assigned_head` varchar(100) DEFAULT NULL,
  `department` enum('Digital','Graphics','Sales','Developer') DEFAULT 'Digital',
  `is_active` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `assigned_head`, `department`, `is_active`) VALUES
(1, 'Ashutosh Gahiwal', 'ashu@csismtechnologies.com', 'ashu@123', 'superadmin', NULL, NULL, 1),
(2, 'Rohit Solanki', 'rohitcsism@gmail.com', 'rohit@123', 'admin', NULL, 'Developer', 1),
(3, 'Rohan Tatkare', 'rohancsism@gmail.com', 'rohan@123', 'admin', NULL, 'Sales', 1),
(4, 'Ashish Dhure', 'ashishcsism@gmail.com', 'ashish@123', 'admin', NULL, 'Graphics', 1),
(5, 'Aditya Saroj', 'adityacsism@gmail.com', 'aditya@123', 'admin', NULL, 'Digital', 1),
(6, 'Pratik Nitin Gandole', 'Pratikgandole@gmail.com', '123456', 'employee', '2', 'Developer', 1),
(7, 'Priyanshu Singh ', 'pricsism@gmail.com', 'pri@123', 'employee', '2', 'Developer', 1),
(8, 'Pratik', 'prateek@gmail.com', 'p123', 'employee', '2', 'Developer', 1),
(9, 'Ankur Singh', 'ankursingh@csismtechnologies.com', '12345678', 'intern', '2', 'Developer', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `assigned_tasks`
--
ALTER TABLE `assigned_tasks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UQ_assigned_task` (`assigned_to_user_id`,`task_name`,`due_date`),
  ADD KEY `assigned_by_user_id` (`assigned_by_user_id`),
  ADD KEY `project_id` (`project_id`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `submitted_tasks`
--
ALTER TABLE `submitted_tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `assigned_task_id` (`assigned_task_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `assigned_tasks`
--
ALTER TABLE `assigned_tasks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `submitted_tasks`
--
ALTER TABLE `submitted_tasks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `assigned_tasks`
--
ALTER TABLE `assigned_tasks`
  ADD CONSTRAINT `assigned_tasks_ibfk_1` FOREIGN KEY (`assigned_by_user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `assigned_tasks_ibfk_2` FOREIGN KEY (`assigned_to_user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `assigned_tasks_ibfk_3` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`);

--
-- Constraints for table `submitted_tasks`
--
ALTER TABLE `submitted_tasks`
  ADD CONSTRAINT `submitted_tasks_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `submitted_tasks_ibfk_2` FOREIGN KEY (`assigned_task_id`) REFERENCES `assigned_tasks` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
