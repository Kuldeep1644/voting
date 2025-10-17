-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 17, 2025 at 02:50 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `django`
--

-- --------------------------------------------------------

--
-- Table structure for table `createaccount`
--

CREATE TABLE `createaccount` (
  `acno` varchar(50) NOT NULL,
  `name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `pin` int(11) NOT NULL,
  `fname` varchar(50) NOT NULL,
  `phone` varchar(50) NOT NULL,
  `gender` varchar(50) NOT NULL,
  `state` varchar(50) NOT NULL,
  `city` varchar(50) NOT NULL,
  `country` varchar(50) NOT NULL,
  `amount` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `createaccount`
--

INSERT INTO `createaccount` (`acno`, `name`, `email`, `pin`, `fname`, `phone`, `gender`, `state`, `city`, `country`, `amount`) VALUES
('SBI102', 'Kuldeep', 'k@gmail.com', 1234, 'Mr.Khushi Ram', '9784651320', 'Male', 'India', 'Uk', 'Dehradun', 53965),
('SBI104', 'Aashika Sharma', 'a@gmail.com', 1234, 'Mr. Kunwar Singh Sharma', '5874963210', 'Male', 'India', 'UK', 'Dehradun', 45965);

-- --------------------------------------------------------

--
-- Table structure for table `loguser`
--

CREATE TABLE `loguser` (
  `uname` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `loguser`
--

INSERT INTO `loguser` (`uname`, `password`) VALUES
('a@gmail.com', '1234'),
('k@gmail.com', '1234');

-- --------------------------------------------------------

--
-- Table structure for table `mytrans`
--

CREATE TABLE `mytrans` (
  `tid` int(11) NOT NULL,
  `acno` varchar(100) NOT NULL,
  `amount` varchar(100) NOT NULL,
  `date` varchar(100) NOT NULL,
  `description` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mytrans`
--

INSERT INTO `mytrans` (`tid`, `acno`, `amount`, `date`, `description`) VALUES
(1, 'SBI102', '1000', '2025-07-28', 'Withdrow'),
(2, 'SBI102', '1000', '2025-07-28', 'Deposite'),
(5, 'SBI104', '5000', '2025-07-30', 'Transfer'),
(6, 'SBI102', '5000', '2025-07-30', 'Recived'),
(7, 'SBI102', '1000', '2025-08-02', 'Deposite'),
(8, 'SBI102', '1000', '2025-08-02', 'Withdrow'),
(9, 'SBI104', '1000', '2025-08-02', 'Transfer'),
(10, 'SBI102', '1000', '2025-08-02', 'Recived'),
(11, 'SBI104', '1000', '2025-08-02', 'Deposite'),
(12, 'SBI104', '8000', '2025-08-02', 'Withdrow');

-- --------------------------------------------------------

--
-- Table structure for table `party`
--

CREATE TABLE `party` (
  `pid` int(11) NOT NULL,
  `pname` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `party`
--

INSERT INTO `party` (`pid`, `pname`) VALUES
(2, 'Congress');

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `course` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`id`, `name`, `course`) VALUES
(1, 'Kartik', 'MCA'),
(2, 'Sonia Negi', 'BCA'),
(3, 'Aashika Sharma', 'MBA'),
(11, 'Ayush Rawat', 'BCA');

-- --------------------------------------------------------

--
-- Table structure for table `uinfo`
--

CREATE TABLE `uinfo` (
  `name` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `phone` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `uinfo`
--

INSERT INTO `uinfo` (`name`, `password`, `email`, `phone`) VALUES
('Kuldeep Rana', '1010', 'k@gmail.com', '9632587410');

-- --------------------------------------------------------

--
-- Table structure for table `voter`
--

CREATE TABLE `voter` (
  `vid` int(11) NOT NULL,
  `vname` varchar(100) NOT NULL,
  `vemail` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `phone` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `voter`
--

INSERT INTO `voter` (`vid`, `vname`, `vemail`, `password`, `phone`) VALUES
(2, 'Sonia ', 's@gmail.com', '3890', ''),
(4, 'Kuldeep Rana', 'kuldeeprana8174@gmail.com', '8032', '9410598373'),
(5, 'Kartik', 'k@gmail.com', '7944', '9411751093');

-- --------------------------------------------------------

--
-- Table structure for table `voting`
--

CREATE TABLE `voting` (
  `vid` int(11) NOT NULL,
  `pname` varchar(100) NOT NULL,
  `vemail` varchar(100) NOT NULL,
  `date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `voting`
--

INSERT INTO `voting` (`vid`, `pname`, `vemail`, `date`) VALUES
(0, 'Congress', 'k@gmail.com', '2025-10-17');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `createaccount`
--
ALTER TABLE `createaccount`
  ADD PRIMARY KEY (`acno`);

--
-- Indexes for table `loguser`
--
ALTER TABLE `loguser`
  ADD PRIMARY KEY (`uname`);

--
-- Indexes for table `mytrans`
--
ALTER TABLE `mytrans`
  ADD PRIMARY KEY (`tid`);

--
-- Indexes for table `party`
--
ALTER TABLE `party`
  ADD PRIMARY KEY (`pid`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `uinfo`
--
ALTER TABLE `uinfo`
  ADD PRIMARY KEY (`name`);

--
-- Indexes for table `voter`
--
ALTER TABLE `voter`
  ADD PRIMARY KEY (`vid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `mytrans`
--
ALTER TABLE `mytrans`
  MODIFY `tid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `party`
--
ALTER TABLE `party`
  MODIFY `pid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `student`
--
ALTER TABLE `student`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `voter`
--
ALTER TABLE `voter`
  MODIFY `vid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
