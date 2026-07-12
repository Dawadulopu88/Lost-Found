-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 07, 2024 at 12:43 AM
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
-- Database: `lost_and_found`
--

CREATE DATABASE IF NOT EXISTS `lost_and_found` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `lost_and_found`;

-- --------------------------------------------------------

--
-- Table structure for table `audit_log`
--

CREATE TABLE `audit_log` (
  `Audit_ID` int(11) NOT NULL,
  `Action_Type` varchar(50) NOT NULL,
  `Action_Description` text NOT NULL,
  `Action_Date` date DEFAULT NULL,
  `Action_Time` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_log`
--

INSERT INTO `audit_log` (`Audit_ID`, `Action_Type`, `Action_Description`, `Action_Date`, `Action_Time`) VALUES
(1, 'Login', 'User Sohail Rahman logged in', '2023-08-15', '18:20:50'),
(2, 'Logout', 'Admin Molla Rashied Hussein logged in.', '2024-03-02', '07:45:30'),
(3, 'Profile Update', 'User Aminur Rahman updated profile', '2025-11-28', '13:10:20'),
(4, 'Login', 'User Fahim Khan logged in', '2024-06-19', '22:05:40'),
(5, 'Profile Update', 'Admin Md. Daudul Islam updated profile.', '2024-01-10', '09:35:10'),
(6, 'Logout', 'User Tariq Mahmood logged out', '2023-12-25', '11:50:00'),
(7, 'Login', 'Admin Saswata Ghosal logged in.', '2024-07-31', '16:15:20'),
(8, 'Profile Update', 'User Samiul Islam updated profile', '2025-09-04', '20:30:10');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `Category_ID` int(11) NOT NULL,
  `Category_Name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`Category_ID`, `Category_Name`) VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Books'),
(4, 'Jewelry'),
(5, 'Wallets'),
(6, 'Keys'),
(7, 'Bags'),
(8, 'Documents');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `Feedback_ID` int(11) NOT NULL,
  `User_ID` int(11) DEFAULT NULL,
  `Feedback_Text` text NOT NULL,
  `Rating` int(11) DEFAULT NULL CHECK (`Rating` >= 1 and `Rating` <= 5),
  `Feedback_Date` date DEFAULT NULL,
  `Feedback_Time` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`Feedback_ID`, `User_ID`, `Feedback_Text`, `Rating`, `Feedback_Date`, `Feedback_Time`) VALUES
(1, 1, 'Great service, fast response time.', 5, '2024-11-18', '12:21:45'),
(2, 2, 'The system is easy to use but needs improvements.', 3, '2024-10-05', '19:34:22'),
(3, 3, 'Had a good experience, thanks for your help.', 4, '2024-07-23', '03:15:59'),
(4, 4, 'Found the website a bit slow.', 2, '2024-09-10', '09:05:47'),
(5, 5, 'Helpful staff and quick resolution.', 5, '2024-08-15', '21:42:13'),
(6, 6, 'The item claim process was simple and fast.', 5, '2024-06-01', '16:59:32'),
(7, 7, 'The website needs more features.', 3, '2024-05-17', '23:47:56'),
(8, 8, 'I would recommend this service to others.', 4, '2024-12-04', '07:09:18');

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `Item_ID` int(11) NOT NULL,
  `Item_Name` varchar(50) NOT NULL,
  `Category_ID` int(11) DEFAULT NULL,
  `User_ID` int(11) DEFAULT NULL,
  `Item_Type` enum('Lost','Found') NOT NULL,
  `Location_ID` int(11) DEFAULT NULL,
  `Description` text DEFAULT NULL,
  `Date_Reported` date NOT NULL,
  `Status` varchar(20) DEFAULT 'Unclaimed'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`Item_ID`, `Item_Name`, `Category_ID`, `User_ID`, `Item_Type`, `Location_ID`, `Description`, `Date_Reported`, `Status`) VALUES
(1, 'Laptop', 1, 1, 'Lost', 1, 'Black Dell laptop with stickers on the back', '2024-11-23', 'Under Review'),
(2, 'Jacket', 2, 2, 'Found', 2, 'Blue jacket, size L', '2024-09-14', 'Claimed'),
(3, 'Book', 3, 3, 'Lost', 3, 'Novel titled \"The Lost City\" in Bengali', '2024-07-19', 'Unclaimed'),
(4, 'Gold Ring', 4, 4, 'Found', 4, 'Gold ring with a diamond, found near the station', '2024-10-30', 'Being Processed'),
(5, 'Wallet', 5, 5, 'Lost', 5, 'Brown leather wallet with ID and cards', '2024-08-05', 'Unclaimed'),
(6, 'Car Keys', 6, 6, 'Found', 6, 'Car keys with a keychain', '2024-06-21', 'Under Review'),
(7, 'Handbag', 7, 7, 'Lost', 7, 'Small black handbag', '2024-05-16', 'Completed'),
(8, 'Passport', 8, 8, 'Found', 8, 'Bangladeshi passport found in the mall', '2024-12-01', 'Cancelled');

-- --------------------------------------------------------

--
-- Table structure for table `locations`
--

CREATE TABLE `locations` (
  `Location_ID` int(11) NOT NULL,
  `Location_Name` varchar(50) NOT NULL,
  `Address` varchar(100) DEFAULT NULL,
  `Additional_Details` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `locations`
--

INSERT INTO `locations` (`Location_ID`, `Location_Name`, `Address`, `Additional_Details`) VALUES
(1, 'Sadarghat', '123 Sadarghat, Dhaka', 'Near the river port'),
(2, 'New Market', '456 New Market, Dhaka', 'Opposite the bus terminal'),
(3, 'Dhaka University', '789 Shahbagh, Dhaka', 'Near the central library'),
(4, 'Kamalapur Railway Station', '101 Kamalapur, Dhaka', 'Near Platform 1'),
(5, 'Hazrat Shahjalal International Airport', '202 Kurmitola, Dhaka', 'Near the baggage area'),
(6, 'Gulshan-2', '303 Gulshan Ave, Dhaka', 'Near the commercial district'),
(7, 'Jatiyo Sangsad Bhaban', '404 Sher-e-Bangla Nagar, Dhaka', 'Near the parliament building'),
(8, 'Bashundhara City Mall', '505 Panthapath, Dhaka', 'Largest shopping mall in Dhaka');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `Notification_ID` int(11) NOT NULL,
  `User_ID` int(11) DEFAULT NULL,
  `Message` text NOT NULL,
  `Is_Read` tinyint(1) DEFAULT 0,
  `Notification_Date` date DEFAULT NULL,
  `Notification_Time` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`Notification_ID`, `User_ID`, `Message`, `Is_Read`, `Notification_Date`, `Notification_Time`) VALUES
(1, 1, 'You have a new message from support.', 0, '2024-11-23', '15:42:03'),
(2, 2, 'Your report has been reviewed.', 1, '2024-09-10', '11:25:48'),
(3, 3, 'Please update your profile.', 0, '2024-08-05', '02:14:59'),
(4, 4, 'New feedback received on your report.', 1, '2024-10-25', '09:38:14'),
(5, 5, 'Item found and awaiting pickup.', 0, '2024-07-17', '23:47:02'),
(6, 6, 'Your request is now in process.', 1, '2024-06-03', '08:59:27'),
(7, 7, 'Reminder: Claim your lost item.', 0, '2024-12-02', '17:56:43'),
(8, 8, 'Action required: Please verify your account.', 1, '2024-05-29', '14:33:12');

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `Report_ID` int(11) NOT NULL,
  `User_ID` int(11) DEFAULT NULL,
  `Report_Title` varchar(100) NOT NULL,
  `Report_Description` text DEFAULT NULL,
  `Report_Date` date DEFAULT NULL,
  `Report_Time` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`Report_ID`, `User_ID`, `Report_Title`, `Report_Description`, `Report_Date`, `Report_Time`) VALUES
(1, 1, 'Issue with Lost Item', 'A detailed report regarding the lost item issue at the central location.', '2024-11-23', '05:14:29'),
(2, 2, 'User Feedback Regarding Service', 'User submitted feedback regarding their experience with the reporting system.', '2024-09-10', '12:22:11'),
(3, 3, 'Profile Update Issue', 'There was an issue when users tried to update their profiles; the changes were not saved.', '2024-07-19', '18:03:47'),
(4, 4, 'Lost Item Verification', 'A verification request for the lost item reported at the downtown location.', '2024-10-30', '20:35:59'),
(5, 5, 'Late Response Issue', 'The response time for claiming lost items has been significantly delayed, causing user dissatisfaction.', '2024-08-05', '14:09:18'),
(6, 6, 'Feedback Submission Issue', 'The feedback form was not accepting entries from some users, creating confusion.', '2024-06-21', '16:57:31'),
(7, 7, 'Transaction Process Delay', 'There has been a delay in processing transactions related to lost items.', '2024-05-16', '08:48:03'),
(8, 8, 'System Maintenance', 'Scheduled maintenance affecting the lost and found system, with expected downtime of 3 hours.', '2024-12-01', '09:25:42');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `Setting_ID` int(11) NOT NULL,
  `Setting_Name` varchar(50) NOT NULL,
  `Setting_Value` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`Setting_ID`, `Setting_Name`, `Setting_Value`) VALUES
(1, 'EnableNotifications', 'true'),
(2, 'WebsiteURL', 'https://www.LAFSDB.com'),
(3, 'MaxUploadSize', '200MB'),
(4, 'AllowProfileUpdates', 'false'),
(5, 'MaxItemsAllowed', '50'),
(6, 'EnableDarkMode', 'true'),
(7, 'SystemMaintenanceDate', '2025-01-01'),
(8, 'NotificationTimeInterval', '30');

-- --------------------------------------------------------

--
-- Table structure for table `system_log`
--

CREATE TABLE `system_log` (
  `Audit_Trail_ID` int(11) NOT NULL,
  `Action_Type` varchar(50) NOT NULL,
  `Action_Description` text NOT NULL,
  `Action_By` int(11) DEFAULT NULL,
  `Action_Date` date DEFAULT NULL,
  `Action_Time` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_log`
--

INSERT INTO `system_log` (`Audit_Trail_ID`, `Action_Type`, `Action_Description`, `Action_By`, `Action_Date`, `Action_Time`) VALUES
(1, 'Item Report', 'User Sohail Rahman reported a lost laptop', 1, '2024-11-25', '03:45:32'),
(2, 'Profile Update', 'User Rina Sultana updated their contact information', 2, '2024-10-02', '18:22:01'),
(3, 'Item Claim', 'User Aminur Rahman claimed a found jacket', 3, '2024-07-15', '06:03:59'),
(4, 'Transaction Update', 'Transaction for lost book was completed', 4, '2024-09-12', '13:57:17'),
(5, 'Report Submission', 'User Nusrat Jahan submitted a lost wallet report', 5, '2024-08-20', '21:10:42'),
(6, 'Item Report', 'User Tariq Mahmood reported found keys', 6, '2024-06-04', '16:42:18'),
(7, 'Transaction Status Update', 'Transaction for found handbag marked as completed', 7, '2024-05-23', '00:30:15'),
(8, 'Item Report', 'User Rasheda Begum reported found passport', 8, '2024-12-09', '04:56:47');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `Transaction_ID` int(11) NOT NULL,
  `Item_ID` int(11) DEFAULT NULL,
  `Transaction_Date` date DEFAULT NULL,
  `Transaction_Time` time DEFAULT NULL,
  `Status` enum('In Process','Completed','Cancelled') DEFAULT 'In Process'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`Transaction_ID`, `Item_ID`, `Transaction_Date`, `Transaction_Time`, `Status`) VALUES
(1, 1, '2024-11-22', '13:25:59', 'In Process'),
(2, 2, '2024-08-11', '10:40:35', 'Completed'),
(3, 3, '2024-09-15', '07:22:05', 'In Process'),
(4, 4, '2024-10-02', '17:30:47', 'Completed'),
(5, 5, '2024-06-25', '19:58:16', 'In Process'),
(6, 6, '2024-12-01', '03:12:53', 'Cancelled'),
(7, 7, '2024-07-20', '08:45:09', 'Cancelled'),
(8, 8, '2024-09-30', '21:55:28', 'In Process');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `User_ID` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Role` enum('Admin','User') DEFAULT 'User',
  `Phone` varchar(15) DEFAULT NULL,
  `Email` varchar(50) NOT NULL,
  `Address` varchar(100) DEFAULT NULL,
  `Activity_Date` date DEFAULT NULL,
  `Activity_Time` time DEFAULT NULL,
  `Activity_Type` enum('Login','Logout','Update Profile') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`User_ID`, `Name`, `Role`, `Phone`, `Email`, `Address`, `Activity_Date`, `Activity_Time`, `Activity_Type`) VALUES
(1, 'Sohail Rahman', 'User', '01712345678', 'sohail@gmail.com', '123 Gulshan Ave, Dhaka', '2024-11-17', '14:45:32', 'Login'),
(2, 'Molla Rashied Hussein', 'Admin', '01823456789', 'molla.rashied.hussein@gmail.com', '456 Dhanmondi Rd, Dhaka', '2024-09-08', '08:12:55', 'Logout'),
(3, 'Aminur Rahman', 'User', '01934567890', 'aminur@gmail.com', '789 Mirpur Rd, Dhaka', '2024-06-25', '11:30:27', 'Login'),
(4, 'Fahim Khan', 'User', '01645678901', 'fahim@gmail.com', '101 Banani Rd, Dhaka', '2024-10-19', '19:15:03', 'Logout'),
(5, 'Md. Daudul Islam', 'Admin', '01756789012', 'md.daudul.islam@gmail.com', '202 Uttara, Dhaka', '2024-07-23', '22:52:10', 'Login'),
(6, 'Tariq Mahmood', 'User', '01867890123', 'tariq@gmail.com', '303 Mohammadpur, Dhaka', '2024-08-05', '16:01:42', 'Logout'),
(7, 'Saswata Ghosal', 'Admin', '01978901234', 'saswata.ghosal@gmail.com', '404 Banasree, Dhaka', '2024-12-01', '09:10:18', 'Update Profile'),
(8, 'Samiul Islam', 'User', '01689012345', 'samiul@gmail.com', '505 Khilgaon, Dhaka', '2024-09-12', '18:30:49', 'Update Profile');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`Audit_ID`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`Category_ID`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`Feedback_ID`),
  ADD KEY `User_ID` (`User_ID`);

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`Item_ID`),
  ADD KEY `Category_ID` (`Category_ID`),
  ADD KEY `User_ID` (`User_ID`),
  ADD KEY `Location_ID` (`Location_ID`);

--
-- Indexes for table `locations`
--
ALTER TABLE `locations`
  ADD PRIMARY KEY (`Location_ID`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`Notification_ID`),
  ADD KEY `User_ID` (`User_ID`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`Report_ID`),
  ADD KEY `User_ID` (`User_ID`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`Setting_ID`);

--
-- Indexes for table `system_log`
--
ALTER TABLE `system_log`
  ADD PRIMARY KEY (`Audit_Trail_ID`),
  ADD KEY `Action_By` (`Action_By`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`Transaction_ID`),
  ADD KEY `Item_ID` (`Item_ID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`User_ID`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `Audit_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `Category_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `Feedback_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `Item_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `locations`
--
ALTER TABLE `locations`
  MODIFY `Location_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `Notification_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `Report_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `Setting_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `system_log`
--
ALTER TABLE `system_log`
  MODIFY `Audit_Trail_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `Transaction_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `User_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `feedback`
--
ALTER TABLE `feedback`
  ADD CONSTRAINT `feedback_ibfk_1` FOREIGN KEY (`User_ID`) REFERENCES `users` (`User_ID`);

--
-- Constraints for table `items`
--
ALTER TABLE `items`
  ADD CONSTRAINT `items_ibfk_1` FOREIGN KEY (`Category_ID`) REFERENCES `categories` (`Category_ID`),
  ADD CONSTRAINT `items_ibfk_2` FOREIGN KEY (`User_ID`) REFERENCES `users` (`User_ID`),
  ADD CONSTRAINT `items_ibfk_3` FOREIGN KEY (`Location_ID`) REFERENCES `locations` (`Location_ID`);

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`User_ID`) REFERENCES `users` (`User_ID`);

--
-- Constraints for table `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `reports_ibfk_1` FOREIGN KEY (`User_ID`) REFERENCES `users` (`User_ID`);

--
-- Constraints for table `system_log`
--
ALTER TABLE `system_log`
  ADD CONSTRAINT `system_log_ibfk_1` FOREIGN KEY (`Action_By`) REFERENCES `users` (`User_ID`);

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`Item_ID`) REFERENCES `items` (`Item_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;