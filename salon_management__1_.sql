-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 07, 2025 at 09:28 AM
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
-- Database: `salon_management (1)`
--

-- --------------------------------------------------------

--
-- Table structure for table `qua`
--

CREATE TABLE `qua` (
  `date` varchar(10) NOT NULL,
  `qua` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_about`
--

CREATE TABLE `tbl_about` (
  `About_id` int(2) NOT NULL,
  `Description` varchar(100) NOT NULL,
  `Phone` int(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_appointment`
--

CREATE TABLE `tbl_appointment` (
  `App_id` int(2) NOT NULL,
  `Reg_no` int(2) NOT NULL,
  `ser_cat_id` varchar(20) NOT NULL,
  `Cat_id` int(2) NOT NULL,
  `Date` date NOT NULL,
  `Time` time NOT NULL,
  `Staff_id` int(2) NOT NULL,
  `Status` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_appointment`
--

INSERT INTO `tbl_appointment` (`App_id`, `Reg_no`, `ser_cat_id`, `Cat_id`, `Date`, `Time`, `Staff_id`, `Status`) VALUES
(8, 1, '1', 1, '2017-07-13', '14:30:00', 3, 3),
(16, 1, '1', 1, '2025-01-26', '12:00:00', 3, 3),
(17, 1, '1', 1, '2025-01-26', '12:16:00', 3, 3),
(18, 1, '1', 1, '2025-01-26', '11:32:00', 4, 3),
(19, 1, '1', 1, '2025-01-26', '13:41:00', 10, 3),
(20, 1, '1', 1, '2025-02-02', '15:21:00', 4, 3),
(21, 1, '1', 1, '2025-01-30', '13:06:00', 4, 3),
(22, 31, '1', 1, '2025-01-30', '15:11:00', 25, 3),
(23, 31, '1', 1, '2025-01-30', '16:16:00', 25, 3),
(24, 33, '1', 1, '2025-01-31', '13:44:00', 32, 2),
(25, 33, '1', 1, '2025-02-04', '14:30:00', 32, 2),
(26, 33, '1', 1, '2025-02-07', '10:44:00', 32, 2),
(27, 34, '1', 1, '2025-02-18', '11:34:00', 32, 2),
(28, 34, '1', 1, '2025-02-12', '11:45:00', 32, 2),
(29, 32, '1', 1, '2025-02-27', '11:47:00', 32, 2),
(30, 33, '1', 1, '2025-02-19', '14:11:00', 32, 2),
(31, 33, '1', 1, '2025-02-20', '15:43:00', 32, 3),
(32, 33, '1', 1, '2025-02-21', '11:31:00', 32, 2),
(33, 35, '1', 1, '2025-03-13', '11:00:00', 32, 2),
(34, 36, '1', 1, '2025-03-19', '15:58:00', 32, 1),
(35, 36, '2', 1, '2025-02-24', '14:47:00', 34, 1),
(36, 36, '1', 1, '2025-02-25', '15:48:00', 32, 1),
(37, 36, '3', 1, '2025-02-28', '15:49:00', 32, 1),
(38, 36, '1', 1, '2025-03-06', '14:49:00', 32, 1),
(39, 36, '1', 1, '2025-04-01', '14:50:00', 32, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_bill`
--

CREATE TABLE `tbl_bill` (
  `Bill_id` int(2) NOT NULL,
  `Bill_no` int(5) NOT NULL,
  `Bill_date` date NOT NULL,
  `Reg_id` int(2) NOT NULL,
  `Item_id` int(2) NOT NULL,
  `Total_amount` int(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_brand`
--

CREATE TABLE `tbl_brand` (
  `Brand_id` int(2) NOT NULL,
  `Brand_name` varchar(20) NOT NULL,
  `Status` varchar(8) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_brand`
--

INSERT INTO `tbl_brand` (`Brand_id`, `Brand_name`, `Status`) VALUES
(1, 'Loreal', '1'),
(2, 'Lakme', '1'),
(3, 'Dove', '1'),
(4, 'Pantene', '1');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_category`
--

CREATE TABLE `tbl_category` (
  `ser_cat_id` int(5) NOT NULL,
  `Cat_id` int(5) NOT NULL,
  `ser_cat_name` varchar(50) NOT NULL,
  `ser_cat_price` int(10) NOT NULL,
  `status` int(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_category`
--

INSERT INTO `tbl_category` (`ser_cat_id`, `Cat_id`, `ser_cat_name`, `ser_cat_price`, `status`) VALUES
(1, 1, 'Hair Cut', 150, 1),
(2, 1, 'Hair Coloring', 500, 1),
(3, 1, 'Hair Straightening', 5000, 1),
(4, 1, 'Hair Dye', 200, 1),
(5, 1, 'Hair Smoothening', 6000, 1),
(6, 2, 'Manicure', 500, 1),
(7, 2, 'Pedicure', 100, 1),
(8, 2, 'Gel polish', 100, 1),
(9, 2, 'Nail Art', 120, 1),
(10, 2, 'Nail cut', 50, 1),
(11, 3, 'Saree drapping', 1000, 1),
(12, 3, 'Makeup', 5000, 1),
(13, 3, 'Mehendhi', 500, 1),
(14, 3, 'Brow Shaping', 30, 1),
(15, 4, 'Back massage', 1000, 1),
(16, 4, 'Body massage', 1000, 1),
(17, 4, 'Full Massage', 2000, 1),
(18, 5, 'Facial', 500, 1),
(19, 5, 'Makeup', 1000, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_district`
--

CREATE TABLE `tbl_district` (
  `Dis_id` int(2) NOT NULL,
  `Dis_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_district`
--

INSERT INTO `tbl_district` (`Dis_id`, `Dis_name`) VALUES
(1, 'Kasarkode'),
(2, 'Kannur'),
(3, 'Wayanad'),
(4, 'Kozhikode'),
(5, 'Malappuram'),
(6, 'Palakkad'),
(7, 'Thrissur'),
(8, 'Eranakulam'),
(9, 'Idukki'),
(10, 'Kottayam'),
(11, 'Alappuzha'),
(12, 'Pathanamthitta'),
(13, 'Kollam'),
(14, 'Thiruvanathapuram');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_feedback`
--

CREATE TABLE `tbl_feedback` (
  `Feed_id` int(2) NOT NULL,
  `Reg_id` int(2) NOT NULL,
  `Date` date NOT NULL,
  `Feed_msg` varchar(100) NOT NULL,
  `status` int(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_items`
--

CREATE TABLE `tbl_items` (
  `Item_id` int(2) NOT NULL,
  `Item_name` varchar(50) NOT NULL,
  `Brand_id` int(2) NOT NULL,
  `Item_Cat_id` int(2) NOT NULL,
  `Item_price` int(50) NOT NULL,
  `Item_stock` int(50) NOT NULL,
  `Item_image` varchar(100) NOT NULL,
  `status` int(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_items`
--

INSERT INTO `tbl_items` (`Item_id`, `Item_name`, `Brand_id`, `Item_Cat_id`, `Item_price`, `Item_stock`, `Item_image`, `status`) VALUES
(3, 'condictionar', 1, 1, 200, 50, 'shampoo.webp', 1),
(4, 'soap', 3, 1, 24, 100, 'soap.webp', 1),
(5, 'shampoo', 4, 1, 400, 66, '61xY1NGu3VL.webp', 1),
(6, 'face wash', 3, 4, 55, 100, 'oars-and-alps-face-essentials-kit-1.webp', 1),
(7, 'Hair Gel', 1, 1, 44, 55, '71Tc_HTtVGL._SL1500_550x550.webp', 1),
(8, 'Hair Oil', 3, 1, 70, 44, 'mens-hair-oil-faq-2.webp', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_item_category`
--

CREATE TABLE `tbl_item_category` (
  `Item_Cat_id` int(2) NOT NULL,
  `Item_Cat_name` varchar(50) NOT NULL,
  `Description` varchar(100) NOT NULL,
  `Status` int(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_item_category`
--

INSERT INTO `tbl_item_category` (`Item_Cat_id`, `Item_Cat_name`, `Description`, `Status`) VALUES
(1, 'Hair kit', 'Hair kitt', 1),
(2, 'Nail kit', 'Nail kit\r\n', 1),
(3, 'Eye kit', 'Eye kit\r\n', 1),
(4, 'Face kit', 'facial kit', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_leave`
--

CREATE TABLE `tbl_leave` (
  `Leave_id` int(2) NOT NULL,
  `Reg_id` int(2) NOT NULL,
  `Section` varchar(50) NOT NULL,
  `Date` date NOT NULL,
  `Reason` varchar(70) NOT NULL,
  `Status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_login`
--

CREATE TABLE `tbl_login` (
  `Log_id` int(2) NOT NULL,
  `Username` varchar(50) NOT NULL,
  `Password` varchar(50) NOT NULL,
  `Role_id` int(5) NOT NULL,
  `Reg_id` int(2) NOT NULL,
  `Status` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_login`
--

INSERT INTO `tbl_login` (`Log_id`, `Username`, `Password`, `Role_id`, `Reg_id`, `Status`) VALUES
(3, 'admin', 'admin', 0, 0, 0),
(36, 'salon@1234', '3b696a330998c7f93b0a1c54c843236c', 3, 4, 1),
(37, 'sahib@gmail.com', '3b696a330998c7f93b0a1c54c843236c', 2, 32, 1),
(39, 'rahul@gmail.com', '3b696a330998c7f93b0a1c54c843236c', 2, 34, 1),
(40, 'babua@123', '3b696a330998c7f93b0a1c54c843236c', 3, 5, 1),
(41, 'asif@gmail.com', '', 1, 35, 1),
(42, 'asif123@gmail.com', '3b696a330998c7f93b0a1c54c843236c', 1, 36, 1),
(43, 'rushi@gmail.com', '3b696a330998c7f93b0a1c54c843236c', 3, 6, 1),
(44, 'faraz@gmail.com', '3b696a330998c7f93b0a1c54c843236c', 2, 37, 1),
(45, 'hassan@gmail.com', '3b696a330998c7f93b0a1c54c843236c', 2, 38, 1),
(46, 'abujar@gmail.com', '3b696a330998c7f93b0a1c54c843236c', 2, 39, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_payment`
--

CREATE TABLE `tbl_payment` (
  `Pay_id` int(2) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Card_no` varchar(50) NOT NULL,
  `Cvv` int(50) NOT NULL,
  `Bank` varchar(50) NOT NULL,
  `Expiry` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_payment`
--

INSERT INTO `tbl_payment` (`Pay_id`, `Name`, `Card_no`, `Cvv`, `Bank`, `Expiry`) VALUES
(1, 'Liya Mathew', '123456789123456', 123, 'Federal Bank', '2020-08-02'),
(2, 'Jannet George', '147258369741852', 147, 'Federal Bank', '2020-08-05');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_payments`
--

CREATE TABLE `tbl_payments` (
  `id` int(11) NOT NULL,
  `cust_name` varchar(255) NOT NULL,
  `card_no` varchar(16) NOT NULL,
  `cvv` varchar(4) NOT NULL,
  `bank_name` varchar(255) NOT NULL,
  `expiry_date` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_payments`
--

INSERT INTO `tbl_payments` (`id`, `cust_name`, `card_no`, `cvv`, `bank_name`, `expiry_date`, `created_at`) VALUES
(1, 'asif', '8174876406038527', '484', 'SBI', '2037-08-01', '2025-02-22 13:00:52'),
(2, 'asif', '8174876406038527', '484', 'SBI', '2037-08-01', '2025-02-22 13:06:21'),
(3, 'asif', '8174060385278764', '744', 'SBI', '2037-08-02', '2025-02-22 13:06:39'),
(4, 'asif', '4455668877112233', '744', 'SBI', '2025-02-11', '2025-02-27 08:26:50'),
(5, 'asif', '4466221177664422', '844', 'SBI', '2025-02-14', '2025-02-27 08:27:27'),
(6, 'asif', '6622774499886633', '664', 'SBI', '2025-02-18', '2025-02-27 08:28:13'),
(7, 'asif', '8844662233774411', '885', 'SBI', '2025-02-12', '2025-02-27 08:29:08'),
(8, 'asif', '8844662233774411', '557', 'SBI', '2025-02-17', '2025-02-27 08:29:54');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_purchase`
--

CREATE TABLE `tbl_purchase` (
  `Pur_id` int(2) NOT NULL,
  `Reg_id` int(2) NOT NULL,
  `Date` date NOT NULL,
  `Item_id` int(2) NOT NULL,
  `Quantity` int(10) NOT NULL,
  `Total` int(50) NOT NULL,
  `Status` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_purchase`
--

INSERT INTO `tbl_purchase` (`Pur_id`, `Reg_id`, `Date`, `Item_id`, `Quantity`, `Total`, `Status`) VALUES
(8, 36, '2025-02-27', 3, 1, 200, 1),
(9, 36, '2025-02-27', 4, 2, 0, 1),
(10, 36, '2025-02-27', 5, 520, 0, 1),
(11, 36, '2025-02-27', 7, 500, 22000, 1),
(12, 36, '2025-02-27', 8, 700, 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_registration`
--

CREATE TABLE `tbl_registration` (
  `Reg_id` int(2) NOT NULL,
  `F_name` varchar(50) NOT NULL,
  `L_name` varchar(50) NOT NULL,
  `Gender` varchar(10) NOT NULL,
  `House_name` varchar(70) NOT NULL,
  `City` varchar(20) NOT NULL,
  `Dis_id` int(15) NOT NULL,
  `Mobile` varchar(15) NOT NULL,
  `Email` varchar(30) NOT NULL,
  `Image` varchar(50) NOT NULL,
  `Status` int(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_registration`
--

INSERT INTO `tbl_registration` (`Reg_id`, `F_name`, `L_name`, `Gender`, `House_name`, `City`, `Dis_id`, `Mobile`, `Email`, `Image`, `Status`) VALUES
(32, 'sahib', 'khan', 'Male', 'hhh', 'jghgg', 8, '8866447755', 'sahib@gmail.com', 'Untitled.png', 2),
(34, 'rahul', 'xyz', 'Male', 'xyzbb', 'kjnbsdfkj', 9, '8844662255', 'rahul@gmail.com', 'IMG-20240319-WA0000.jpg', 2),
(35, 'asif', 'Patel', 'female', 'hhhff', 'hbdudb', 10, '8844647766', 'asif@gmail.com', 'Untitled.png', 1),
(36, 'asif', 'patel', 'Male', 'hghf', 'mfjhf', 11, '8844667722', 'asif123@gmail.com', 'Untitled.png', 1),
(37, 'faraz', 'shaikh', 'Male', 'nfskljn', 'gbdefi', 2, '7788995566', 'faraz@gmail.com', 'WhatsApp Image 2025-02-22 at 10.19.11_aaf5444f.jpg', 2),
(38, 'hassan', 'khan', 'Male', 'bfkb', 'iugdfib', 8, '8877445599', 'hassan@gmail.com', 'Untitled.png', 2),
(39, 'abujar', 'shah', 'Male', 'knlskn', 'kjdbnfkjb', 7, '8844665599', 'abujar@gmail.com', 'Untitled.png', 2);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_salon`
--

CREATE TABLE `tbl_salon` (
  `id` int(11) NOT NULL,
  `owner_name` varchar(255) NOT NULL,
  `salon_name` varchar(255) NOT NULL,
  `salon_address` text NOT NULL,
  `city` varchar(255) NOT NULL,
  `district_id` int(11) NOT NULL,
  `salon_contact` varchar(20) NOT NULL,
  `owner_email` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 2,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_salon`
--

INSERT INTO `tbl_salon` (`id`, `owner_name`, `salon_name`, `salon_address`, `city`, `district_id`, `salon_contact`, `owner_email`, `image`, `status`, `created_at`, `updated_at`) VALUES
(4, 'rushikesh', 'rsalon', 'hshdsdh', 'dheudh', 9, '9955447722', 'salon@1234', 'Premium Vector _ Silhouette of a man in a hat logo Vector.jpeg', 2, '2025-01-30 07:08:02', '2025-01-30 07:08:02'),
(5, 'babuaa', 'xyz', 'ww.com', 'uudhgsdb', 10, '4466221177', 'babua@123', 'IMG-20240319-WA0000.jpg', 2, '2025-01-30 16:03:27', '2025-01-30 16:03:27'),
(6, 'rushikesh', 'royal salon', 'xyz', 'jhgvdhgv', 2, '7744556611', 'rushi@gmail.com', 'IMG-20240319-WA0000.jpg', 2, '2025-02-22 12:26:13', '2025-02-22 12:26:13');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_salon_specialization`
--

CREATE TABLE `tbl_salon_specialization` (
  `id` int(11) NOT NULL,
  `Reg_id` int(11) NOT NULL,
  `Cat_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_salon_specialization`
--

INSERT INTO `tbl_salon_specialization` (`id`, `Reg_id`, `Cat_id`) VALUES
(2, 4, 1),
(3, 5, 1),
(4, 6, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_service_category`
--

CREATE TABLE `tbl_service_category` (
  `Cat_id` int(2) NOT NULL,
  `Cat_name` varchar(50) NOT NULL,
  `Status` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_service_category`
--

INSERT INTO `tbl_service_category` (`Cat_id`, `Cat_name`, `Status`) VALUES
(1, 'Hair Treatment', 1),
(6, 'facial treatment', 1),
(7, 'Hair Coloring', 1),
(8, 'Body spa', 1),
(9, 'Hair Straighting', 1),
(10, 'Keratin Treatment', 1),
(11, 'Eyebrow Design', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_staff`
--

CREATE TABLE `tbl_staff` (
  `Detail_id` int(2) NOT NULL,
  `Reg_id` int(2) NOT NULL,
  `Cat_id` int(2) NOT NULL,
  `Qualification` varchar(50) NOT NULL,
  `University` varchar(50) NOT NULL,
  `Year_of_pass` year(4) NOT NULL,
  `Experience` varchar(10) NOT NULL,
  `Salon_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_staff`
--

INSERT INTO `tbl_staff` (`Detail_id`, `Reg_id`, `Cat_id`, `Qualification`, `University`, `Year_of_pass`, `Experience`, `Salon_id`) VALUES
(14, 32, 1, 'UG', 'bvcxgfxgfdy', '2009', 'jgcdhkgfd', 4),
(15, 34, 1, 'UG', 'rgert', '2009', 'jgcdhkgfd', 4),
(16, 37, 1, 'UG', 'rgert', '2009', '2', 0),
(17, 38, 6, 'PG', 'skdjb', '2005', '10', 0),
(18, 39, 6, 'UG', 'jhvfcvufv', '2006', '5', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_about`
--
ALTER TABLE `tbl_about`
  ADD PRIMARY KEY (`About_id`);

--
-- Indexes for table `tbl_appointment`
--
ALTER TABLE `tbl_appointment`
  ADD PRIMARY KEY (`App_id`);

--
-- Indexes for table `tbl_bill`
--
ALTER TABLE `tbl_bill`
  ADD PRIMARY KEY (`Bill_id`);

--
-- Indexes for table `tbl_brand`
--
ALTER TABLE `tbl_brand`
  ADD PRIMARY KEY (`Brand_id`);

--
-- Indexes for table `tbl_category`
--
ALTER TABLE `tbl_category`
  ADD PRIMARY KEY (`ser_cat_id`);

--
-- Indexes for table `tbl_district`
--
ALTER TABLE `tbl_district`
  ADD PRIMARY KEY (`Dis_id`);

--
-- Indexes for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  ADD PRIMARY KEY (`Feed_id`);

--
-- Indexes for table `tbl_items`
--
ALTER TABLE `tbl_items`
  ADD PRIMARY KEY (`Item_id`);

--
-- Indexes for table `tbl_item_category`
--
ALTER TABLE `tbl_item_category`
  ADD PRIMARY KEY (`Item_Cat_id`);

--
-- Indexes for table `tbl_leave`
--
ALTER TABLE `tbl_leave`
  ADD PRIMARY KEY (`Leave_id`);

--
-- Indexes for table `tbl_login`
--
ALTER TABLE `tbl_login`
  ADD PRIMARY KEY (`Log_id`);

--
-- Indexes for table `tbl_payment`
--
ALTER TABLE `tbl_payment`
  ADD PRIMARY KEY (`Pay_id`);

--
-- Indexes for table `tbl_payments`
--
ALTER TABLE `tbl_payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_purchase`
--
ALTER TABLE `tbl_purchase`
  ADD PRIMARY KEY (`Pur_id`);

--
-- Indexes for table `tbl_registration`
--
ALTER TABLE `tbl_registration`
  ADD PRIMARY KEY (`Reg_id`);

--
-- Indexes for table `tbl_salon`
--
ALTER TABLE `tbl_salon`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_salon_specialization`
--
ALTER TABLE `tbl_salon_specialization`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_service_category`
--
ALTER TABLE `tbl_service_category`
  ADD PRIMARY KEY (`Cat_id`);

--
-- Indexes for table `tbl_staff`
--
ALTER TABLE `tbl_staff`
  ADD PRIMARY KEY (`Detail_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_about`
--
ALTER TABLE `tbl_about`
  MODIFY `About_id` int(2) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_appointment`
--
ALTER TABLE `tbl_appointment`
  MODIFY `App_id` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `tbl_bill`
--
ALTER TABLE `tbl_bill`
  MODIFY `Bill_id` int(2) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_brand`
--
ALTER TABLE `tbl_brand`
  MODIFY `Brand_id` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_category`
--
ALTER TABLE `tbl_category`
  MODIFY `ser_cat_id` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `tbl_district`
--
ALTER TABLE `tbl_district`
  MODIFY `Dis_id` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  MODIFY `Feed_id` int(2) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_items`
--
ALTER TABLE `tbl_items`
  MODIFY `Item_id` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tbl_item_category`
--
ALTER TABLE `tbl_item_category`
  MODIFY `Item_Cat_id` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_leave`
--
ALTER TABLE `tbl_leave`
  MODIFY `Leave_id` int(2) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_login`
--
ALTER TABLE `tbl_login`
  MODIFY `Log_id` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `tbl_payment`
--
ALTER TABLE `tbl_payment`
  MODIFY `Pay_id` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_payments`
--
ALTER TABLE `tbl_payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tbl_purchase`
--
ALTER TABLE `tbl_purchase`
  MODIFY `Pur_id` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tbl_registration`
--
ALTER TABLE `tbl_registration`
  MODIFY `Reg_id` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `tbl_salon`
--
ALTER TABLE `tbl_salon`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tbl_salon_specialization`
--
ALTER TABLE `tbl_salon_specialization`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_service_category`
--
ALTER TABLE `tbl_service_category`
  MODIFY `Cat_id` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `tbl_staff`
--
ALTER TABLE `tbl_staff`
  MODIFY `Detail_id` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
