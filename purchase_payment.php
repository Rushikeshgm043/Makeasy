<?php
include "customer_header.php";
include 'dbconnect.php';



$uname = $_SESSION['username'];
$sel = "SELECT Reg_id, F_name FROM tbl_registration WHERE Email='$uname'";
$qry = mysqli_query($con, $sel);
$ans = mysqli_fetch_array($qry);
$custid = $ans['Reg_id'];
$custname = $ans['F_name'];

ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payment Details</title>
    <style>
        body {
            font-family: Arial, sans-serif;
        }
        table {
            width: 100%;
            max-width: 600px;
            margin: auto;
            border-collapse: collapse;
        }
        table td {
            padding: 10px;
        }
        h1 {
            text-align: center;
            color: green;
        }
        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
        }
        .home-icon {
            display: block;
            margin: 20px auto;
            width: 100px;
            height: auto;
        }
    </style>
    <script type="text/javascript">
    function validate() {
        var dvar1 = document.getElementById("cust_name");
        if(dvar1.value == "") {
            alert("Select Customer Name ...");
            dvar1.focus();
            return false;
        }
        
        var dvar2 = document.getElementById("txt_Card_no");
        if(dvar2.value == "") {
            alert("Enter Card Number...");
            dvar2.focus();
            return false;
        } else {
            var expn = /^[0-9]+$/;
            if(dvar2.value.match(expn)) {
                if(dvar2.value.length != 16) {
                    alert("Enter a valid 16-digit card number");
                    dvar2.focus();
                    return false;
                }
            } else {
                alert("Enter a valid card number");
                dvar2.focus();
                return false;
            }
        }

        var dvar3 = document.getElementById("txt_cvv");
        if(dvar3.value == "") {
            alert("Enter CVV...");
            dvar3.focus();
            return false;
        } else {
            var expCVV = /^[0-9]{3,4}$/;
            if (!dvar3.value.match(expCVV)) {
                alert("Enter a valid 3 or 4 digit CVV");
                dvar3.focus();
                return false;
            }
        }

        var dvar4 = document.getElementById("txt_Bank_Name");
        if(dvar4.value == "") {
            alert("Enter Bank Name...");
            dvar4.focus();
            return false;
        }

        var dvar5 = document.getElementById("txt_Expiry_Date");
        if(dvar5.value == "") {
            alert("Enter Expiry Date...");
            dvar5.focus();
            return false;
        }
        
        return true;
    }
    </script>
</head>
<body>
    <h1>Payment Details</h1>
    <form name="Credit_payment_Add.php" action="payment_action_purchase.php" method="post" onSubmit="return validate()">
        <table>
            <tr>
                <td>Customer</td>
                <td><input type="text" name="cust_name" id="cust_name" value="<?php echo htmlspecialchars($custname); ?>" readonly/></td>
            </tr>
            <tr>
                <td><b>Card Number</b></td>
                <td><input type="text" name="txt_Card_no" id="txt_Card_no" value=""></td>
            </tr>
            <tr>
                <td><b>CVV</b></td>
                <td><input type="text" name="txt_cvv" id="txt_cvv" value=""></td>
            </tr>
            <tr>
                <td><b>Bank Name</b></td>
                <td><input type="text" name="txt_Bank_Name" id="txt_Bank_Name" value=""></td>
            </tr>
            <tr>
                <td><b>Expiry Date</b></td>
                <td><input type="date" name="txt_Expiry_Date" id="txt_Expiry_Date"></td>
            </tr>
            <tr>
                <td></td>
                <td><input type="submit" name="cmd" id="cmd" value="Save"></td>
            </tr>
        </table>
    </form>
    <div class="back-link">
        <a href="cart_view.php">
            <img src="images/fleche.png" width="24px"> Back
        </a>
    </div>
    <img src="images/home.ico" class="home-icon">
</body>
</html>

<?php
include "footer.php";
?>
