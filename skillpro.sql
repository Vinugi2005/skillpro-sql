

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

-- Database: `skillpro`


-- Table structure for table courses


CREATE TABLE `courses` (
  `id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `duration` varchar(50) DEFAULT NULL,
  `name` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `instructor_id` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `mode` enum('online','offline','hybrid') DEFAULT 'online'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table courses

INSERT INTO `courses` (`id`, `title`, `category`, `duration`, `name`, `description`, `instructor_id`, `image`, `mode`) VALUES
(18, 'Web Development', 'IT', '8 weeks', 'Web Development', 'Learn full stack web development', 5, 'uploads/course_1756481291.png', 'online'),
(19, 'Teaching Methods', 'Education', '6 weeks', 'Teaching Methods', 'Effective teaching techniques', 7, 'uploads/course_1756481330.png', 'hybrid'),
(20, 'Electrical Engineering', 'Engineering', '10 weeks', 'Electrical Engineering', 'Basics of electrical engineering', 8, 'uploads/course_1756481371.jpg', 'online'),
(21, 'Hotel Operations', 'Hospitality', '12 weeks', 'Hotel Operations', 'Learn hotel management operations', 9, 'hotel.jpg', 'online'),
(22, 'Carpentry Mastery', 'Construction', '8 weeks', 'Carpentry Mastery', 'Master carpentry skills', 10, 'uploads/course_1756481382.png', 'online');


-- Table structure for table course_materials


CREATE TABLE `course_materials` (
  `id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table course_materials


INSERT INTO `course_materials` (`id`, `course_id`, `file_name`, `file_path`, `uploaded_at`, `created_at`) VALUES
(3, 18, 'skillpro.pdf', 'uploads/skillpro.pdf', '2025-08-29 15:36:10', '2025-08-29 15:36:10');



-- Table structure for table enrollments


CREATE TABLE `enrollments` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `enrolled_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- Dumping data for table enrollments


INSERT INTO `enrollments` (`id`, `user_id`, `course_id`, `enrolled_at`) VALUES
(4, 4, 18, '2025-08-29 15:36:28');



-- Table structure for table events


CREATE TABLE `events` (
  `id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `event_date` date NOT NULL,
  `location` varchar(150) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- Dumping data for table events


INSERT INTO `events` (`id`, `title`, `description`, `event_date`, `location`, `image`) VALUES
(1, 'Tech Workshop', 'Advanced programming workshop', '2025-09-15', 'SkillPro Hall', 'uploads/event_1756481642.png'),
(3, 'Hotel Management Expo', 'Explore careers and innovations in hotel management', '2025-10-05', 'Colombo', 'uploads/event_1756481562.jpg'),
(4, 'Career Guidance Seminar', 'Guidance for students on career choices', '2025-10-01', 'Colombo Campus Auditorium', 'uploads/event_1756481573.png'),
(5, 'Welding Training', 'Hands-on welding techniques and safety', '2025-09-25', 'Matara', 'uploads/event_1756481590.jpg'),
(6, 'Plumbing Seminar', 'Practical plumbing skills for beginners', '2025-09-20', 'Kandy', 'uploads/event_1756481617.jpg'),
(7, 'IT Workshop', 'Introduction to IT skills and tools', '2025-09-15', 'Colombo', 'uploads/event_1756481661.png');



-- Table structure for table inquiries


CREATE TABLE `inquiries` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `subject` varchar(150) DEFAULT NULL,
  `message` text NOT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- Dumping data for table inquiries


INSERT INTO `inquiries` (`id`, `name`, `email`, `subject`, `message`, `submitted_at`) VALUES
(1, 'Alice Johnson', 'alice@example.com', 'Course Query', 'I want to know more about Python 101', '2025-08-29 15:12:51');



-- Table structure for table instructors


CREATE TABLE `instructors` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `qualification` varchar(150) DEFAULT NULL,
  `specialty` varchar(150) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- Dumping data for table instructors


INSERT INTO `instructors` (`id`, `name`, `qualification`, `specialty`, `photo`, `email`, `user_id`) VALUES
(5, 'Saman Perera', 'BSc IT', 'Information Technology', 'uploads/instructor_5.jpg', 'saman@skillpro.lk', 5),
(7, 'Priya Rathnayake', 'MEd', 'Education', 'priya.jpg', 'priya@skilpro.lk', 7),
(8, 'Dinesh Kumar', 'BEng', 'Engineering', 'uploads/instructor_8.jpg', 'dinesh@skilpro.lk', 8),
(9, 'Maria Silva', 'BBA', 'Hospitality', 'uploads/instructor_9.jpg', 'maria@skilpro.lk', 9),
(10, 'Lakshan Fernando', 'Diploma', 'Construction', 'uploads/instructor_10.jpg', 'lakshan@skilpro.lk', 10);


-- Table structure for table timetable

CREATE TABLE `timetable` (
  `id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `instructor_id` int(11) NOT NULL,
  `title` varchar(150) DEFAULT NULL,
  `day_of_week` enum('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday') NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `location` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- Dumping data for table timetable


INSERT INTO `timetable` (`id`, `course_id`, `instructor_id`, `title`, `day_of_week`, `start_time`, `end_time`, `location`) VALUES
(3, 18, 5, 'Session 01', 'Monday', '10:00:00', '12:00:00', 'Lab 01'),
(4, 18, 5, 'Session 02', 'Tuesday', '22:31:00', '12:10:00', 'Lab 02');


-- Table structure for table users


CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('student','instructor','admin') NOT NULL DEFAULT 'student',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- Dumping data for table users


INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`) VALUES
(4, 'Aloka', 'aloka@gmail.com', '$2y$10$/hMffyH6xtdkgPuZ.ZrmSu3gn7zHWBVzSOFk/l.6VhiFFAlEdc7lO', 'student', '2025-08-29 15:13:29'),
(5, 'Saman Perera', 'saman@skillpro.lk', '$2y$10$sk.Qlav/ivNYypGKly5GhOGiuKgPRhp7GMPIp.aFAtVLUT3lkbFue', 'instructor', '2025-08-29 15:14:26'),
(6, 'admin', 'admin@admin.lk', '$2y$10$rv0noWlG8QPxS.onpfHInuhZcdyeYiUol4q9WFiZTZ9y6i4MAy9Nu', 'admin', '2025-08-29 15:15:25'),
(7, 'Priya Rathnayake', 'priya@skilpro.lk', '<hashed_password>', 'instructor', '2025-08-29 15:20:45'),
(8, 'Dinesh Kumar', 'dinesh@skilpro.lk', '<hashed_password>', 'instructor', '2025-08-29 15:20:45'),
(9, 'Maria Silva', 'maria@skilpro.lk', '<hashed_password>', 'instructor', '2025-08-29 15:20:45'),
(10, 'Lakshan Fernando', 'lakshan@skilpro.lk', '<hashed_password>', 'instructor', '2025-08-29 15:20:45');


-- Indexes for dumped tables



-- Indexes for table courses

ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `instructor_id` (`instructor_id`);


-- Indexes for table course_materials

ALTER TABLE `course_materials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_id` (`course_id`);


-- Indexes for table enrollments

ALTER TABLE `enrollments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `course_id` (`course_id`);


-- Indexes for table events

ALTER TABLE `events`
  ADD PRIMARY KEY (`id`);


-- Indexes for table inquiries

ALTER TABLE `inquiries`
  ADD PRIMARY KEY (`id`);


-- Indexes for table instructors

ALTER TABLE `instructors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `user_id` (`user_id`);


-- Indexes for table timetable

ALTER TABLE `timetable`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_id` (`course_id`),
  ADD KEY `instructor_id` (`instructor_id`);


-- Indexes for table users

ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);


-- AUTO_INCREMENT for dumped tables

-- AUTO_INCREMENT for table courses


ALTER TABLE `courses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;


-- AUTO_INCREMENT for table course_materials

ALTER TABLE `course_materials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;


-- AUTO_INCREMENT for table enrollments

ALTER TABLE `enrollments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;


-- AUTO_INCREMENT for table events

ALTER TABLE `events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;


-- AUTO_INCREMENT for table inquiries

ALTER TABLE `inquiries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;


-- AUTO_INCREMENT for table instructors

ALTER TABLE `instructors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;


-- AUTO_INCREMENT for table timetable


ALTER TABLE `timetable`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;


-- AUTO_INCREMENT for table users

ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;


-- Constraints for dumped tables

-- Constraints for table courses


ALTER TABLE `courses`
  ADD CONSTRAINT `courses_ibfk_1` FOREIGN KEY (`instructor_id`) REFERENCES `instructors` (`id`) ON DELETE SET NULL;


-- Constraints for table course_materials

ALTER TABLE `course_materials`
  ADD CONSTRAINT `course_materials_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE;


-- Constraints for table enrollments

ALTER TABLE `enrollments`
  ADD CONSTRAINT `enrollments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `enrollments_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE;


-- Constraints for table instructors

ALTER TABLE `instructors`
  ADD CONSTRAINT `instructors_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;


-- Constraints for table timetable

ALTER TABLE `timetable`
  ADD CONSTRAINT `timetable_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `timetable_ibfk_2` FOREIGN KEY (`instructor_id`) REFERENCES `instructors` (`id`) ON DELETE CASCADE;
COMMIT;

