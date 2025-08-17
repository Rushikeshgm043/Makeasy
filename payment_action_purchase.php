<?php
include 'dbconnect.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Retrieve form data
    $cust_name = $_POST['cust_name'];
    $card_no = $_POST['txt_Card_no'];
    $cvv = $_POST['txt_cvv'];
    $bank_name = $_POST['txt_Bank_Name'];
    $expiry_date = $_POST['txt_Expiry_Date'];

    // Validate form data
    if (empty($cust_name) || empty($card_no) || empty($cvv) || empty($bank_name) || empty($expiry_date)) {
        echo "All fields are required!";
        exit();
    }

    // Further validations
    if (!preg_match("/^[0-9]{16}$/", $card_no)) {
        echo "Invalid Card Number!";
        exit();
    }

    if (!preg_match("/^[0-9]{3,4}$/", $cvv)) {
        echo "Invalid CVV!";
        exit();
    }

    // Additional validation if needed...

    // Insert payment details into the database
    $query = "INSERT INTO tbl_payments (cust_name, card_no, cvv, bank_name, expiry_date) VALUES ('$cust_name', '$card_no', '$cvv', '$bank_name', '$expiry_date')";
    
    if (mysqli_query($con, $query)) {
        echo "Payment details saved successfully!";
    } else {
        echo "Error: " . mysqli_error($con);
    }

    // Close the database connection
    mysqli_close($con);
}
?>
