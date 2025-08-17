<?php 
include "customer_header.php"; 
include 'dbconnect.php'; 


?> 

<!DOCTYPE html>
<html>
<head>
    <title>Delivery Details</title>
</head>
<body>
    <h1><font color="green">DELIVERY DETAILS</font></h1>
    <form name="Credit_payment_Add.php" action="details_action.php" method="post">
        <table>
            <tr>
                <td>Customer</td>
                <td><input type="text" name="cust_name" id="cust_name" required/></td>
            </tr>
            <tr>
                <td><b>House Name</b></td>
                <td><input type="text" name="add1" id="add1" value="" required></td>
            </tr>
            <tr>
                <td><b>City</b></td>
                <td><input type="text" name="add2" id="add2" value="" required></td>
            </tr>
            <tr>
                <td><b>District</b></td>
                <td>
                    <select name="district" required>
                        <option value="">--Select--</option>
                        <?php 
                        $res = mysqli_query($con, "SELECT * FROM tbl_district");
                        while ($row = mysqli_fetch_array($res)) { 
                        ?>
                            <option value="<?php echo $row['Dis_id']; ?>"> <?php echo $row['Dis_name']; ?></option>
                        <?php 
                        } 
                        ?>
                    </select>
                </td>
            </tr>
            <tr>
                <td><b>Pin</b></td>
                <td><input type="text" name="pin" id="pin" value="" required></td>
            </tr>
            <tr>
                <td><b>Phone</b></td>
                <td><input type="text" name="phone" id="phone" value="" required></td>
            </tr>
            <tr>
                <td></td>
                <td><input type="submit" name="cmd" id="cmd" value="Proceed"></td>
            </tr>
        </table>
    </form>
    <br>
    <a href="cart_view.php">
        <img src="images/fleche.png" width="24px" style="padding-left: 363px;"> Back
    </a>
   
</body>
</html>

<?php include "footer.php"; ?> 
