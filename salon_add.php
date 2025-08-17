<?php
include 'dbconnect.php';
include 'admin_header.php';
?>
<html>
<head>
    <title>Salon Registration</title>
    <h1><font color="green">SALON REGISTRATION</font></h1><br>
</head>
<body>
<form name="salon_add.php" action="salon_action.php" method="post" onSubmit="return validate()" enctype="multipart/form-data">
    <table>
        <tr>
            <td><b>Owner Name</b></td>
            <td><input type="text" name="txt_owner_name" id="txt_owner_name" value="" required onchange='validateName();'></td>
        </tr>
        <tr>
            <td><b>Salon Name</b></td>
            <td><input type="text" name="txt_salon_name" id="txt_salon_name" value="" required></td>
        </tr>
        <tr>
            <td><b>Salon Address</b></td>
            <td><input type="text" name="txt_salon_address" id="txt_salon_address" value="" required></td>
        </tr>
        <tr>
            <td><b>District</b></td>
            <td>
                <select name="txt_district" id="txt_district" id="txt_district" required>
                    <option>--Select--</option>
                    <?php
                    $res = mysqli_query($con, "SELECT * FROM `tbl_district`");
                    while ($row = mysqli_fetch_array($res)) {
                        echo "<option value='{$row['Dis_id']}'>{$row['Dis_name']}</option>";
                    }
                    ?>
                </select>
            </td>
        </tr>
        <tr>
            <td><b>City</b></td>
            <td><input type="text" name="txt_city" id="txt_city" value="" required></td>
        </tr>
        <tr>
            <td><b>Mobile</b></td>
            <td><input type="text" name="txt_mobile" id="txt_mobile" value="" required></td>
        </tr>
        <tr>
            <td><b>Email</b></td>
            <td><input type="email" name="txt_email" id="txt_email" value="" required></td>
        </tr>
        <tr>
            <td><b>Specialization</b></td>
            <td>
                <select name="txt_specialization" id="txt_specialization" required>
                    <option>--Select--</option>
                    <?php
                    $res = mysqli_query($con, "SELECT * FROM `tbl_service_category`");
                    while ($row = mysqli_fetch_array($res)) {
                        echo "<option value='{$row['Cat_id']}'>{$row['Cat_name']}</option>";
                    }
                    ?>
                </select>
            </td>
        </tr>
        <tr>
            <td><b>Password</b></td>
            <td><input type="password" name="txt_pwd" id="txt_pwd" value="" required></td>
        </tr>
        <tr>
            <td><b>Confirm Password</b></td>
            <td><input type="password" name="txt_confirm_pwd" id="txt_confirm_pwd" value="" required></td>
        </tr>
        <tr>
            <td><b>Image</b></td>
            <td><input type="file" name="txt_image" id="txt_image" accept="image/jpg,image/jpeg,image/png" required></td>
        </tr>
        <tr>
            <td colspan="2"><input type="submit" name="cmd" id="cmd" value="Register"></td>
        </tr>
    </table>
</form>

<script>
    // Define the validate function
    function validate() {
        // Validate Owner Name
        var ownerName = document.getElementById('txt_owner_name').value;
        if (ownerName == "") {
            alert("Owner Name is required");
            return false;
        }

        // Validate Salon Name
        var salonName = document.getElementById('txt_salon_name').value;
        if (salonName == "") {
            alert("Salon Name is required");
            return false;
        }

        // Validate Salon Address
        var salonAddress = document.getElementById('txt_salon_address').value;
        if (salonAddress == "") {
            alert("Salon Address is required");
            return false;
        }

        // Validate District
        var district = document.getElementById('txt_district').value;
        if (district == "") {
            alert("District is required");
            return false;
        }

        // Validate City
        var city = document.getElementById('txt_city').value;
        if (city == "") {
            alert("City is required");
            return false;
        }

        // Validate Mobile
        var mobile = document.getElementById('txt_mobile').value;
        if (mobile == "") {
            alert("Mobile is required");
            return false;
        }

        // Validate Email
        var email = document.getElementById('txt_email').value;
        if (email == "") {
            alert("Email is required");
            return false;
        }

        // Validate Specialization
        var specialization = document.getElementById('txt_specialization').value;
        if (specialization == "") {
            alert("Specialization is required");
            return false;
        }

        // Validate Password
        var password = document.getElementById('txt_pwd').value;
        if (password == "") {
            alert("Password is required");
            return false;
        }

        // Validate Confirm Password
        var confirmPassword = document.getElementById('txt_confirm_pwd').value;
        if (confirmPassword == "") {
            alert("Confirm Password is required");
            return false;
        }

        // Validate if passwords match
        if (password !== confirmPassword) {
            alert("Passwords do not match");
            return false;
        }

        // Validate image upload
        var image = document.getElementById('txt_image').value;
        if (image == "") {
            alert("Image is required");
            return false;
        }

        return true; // Form is valid
    }

    // Validate Owner Name (Only alphabets and spaces)
    function validateName() {
        var val = document.getElementById('txt_owner_name').value;
        if (!val.match(/^[A-Za-z\s]{3,}$/)) {
            alert('Only alphabets and spaces are allowed for Owner Name');
            document.getElementById('txt_owner_name').value = "";
            return false;
        }
        return true;
    }
</script>

</body>
</html>
