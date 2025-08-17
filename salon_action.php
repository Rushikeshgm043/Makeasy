<?php
include 'dbconnect.php';

// Sanitize user inputs
$var_owner_name = mysqli_real_escape_string($con, $_POST['txt_owner_name']);
$var_salon_name = mysqli_real_escape_string($con, $_POST['txt_salon_name']);
$var_address = mysqli_real_escape_string($con, $_POST['txt_salon_address']);
$var_district = mysqli_real_escape_string($con, $_POST['txt_district']);
$var_city = mysqli_real_escape_string($con, $_POST['txt_city']);
$var_mobile = mysqli_real_escape_string($con, $_POST['txt_mobile']);
$var_email = mysqli_real_escape_string($con, $_POST['txt_email']);
$var_specialization = mysqli_real_escape_string($con, $_POST['txt_specialization']);
$var_password = mysqli_real_escape_string($con, $_POST['txt_pwd']);
$p = md5($var_password);
$var_image = mysqli_real_escape_string($con, $_FILES["txt_image"]["name"]);

// Check if email already exists
$sel1 = "SELECT * FROM `tbl_salon` WHERE owner_email='$var_email'";
$qry1 = mysqli_query($con, $sel1);

// Error handling for the query
if (!$qry1) {
    die("Query failed: " . mysqli_error($con));
}

$num = mysqli_num_rows($qry1);

if ($num > 0) {
    echo ("<script language='javascript'>window.alert('Email already exists! Try with another..');
           window.location.href='salon_add.php';</script>");
} else {
    // Move the uploaded file
    move_uploaded_file($_FILES["txt_image"]["tmp_name"], "Uploads/" . $_FILES["txt_image"]["name"]);

    // Insert data into the salon table
    $varsql = "INSERT INTO `tbl_salon`(`owner_name`, `salon_name`, `salon_address`, `city`, `district_id`, `salon_contact`, `owner_email`, `image`, `status`) 
               VALUES ('$var_owner_name', '$var_salon_name', '$var_address', '$var_city', '$var_district', '$var_mobile', '$var_email', '$var_image', '2')";

    if (mysqli_query($con, $varsql)) {
        $z = mysqli_insert_id($con); // Get the inserted salon id

        // Insert login data into tbl_login
        $varsql1 = "INSERT INTO `tbl_login`(`Username`, `Password`, `Role_id`, `Reg_id`, `Status`) 
                    VALUES ('$var_email', '$p', '3', '$z', '1')";
        
        // Insert specialization into tbl_salon_specialization
        $varsql2 = "INSERT INTO `tbl_salon_specialization`(`Reg_id`, `Cat_id`) 
                    VALUES ('$z', '$var_specialization')";
        
        mysqli_query($con, $varsql1);
        mysqli_query($con, $varsql2);

        header("Location: admin_salon_view.php");
    } else {
        echo "Error: " . mysqli_error($con);
    }
}
?>
