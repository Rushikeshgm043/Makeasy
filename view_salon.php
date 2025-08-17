<?php
include 'admin_header.php';
include 'dbconnect.php';

$kid = mysqli_real_escape_string($con, $_GET['uid']);
$result = mysqli_query($con, "SELECT s.*, d.Dis_name, ss.Cat_id, sc.Cat_name 
                              FROM tbl_salon s 
                              JOIN tbl_district d ON s.district_id = d.Dis_id 
                              LEFT JOIN tbl_salon_specialization ss ON s.id = ss.Reg_id 
                              LEFT JOIN tbl_service_category sc ON ss.Cat_id = sc.Cat_id 
                              WHERE s.id='$kid'");

if (!$result) {
    die("Query failed: " . mysqli_error($con));
}
?>
<html>
<body background="images/1440x900.jpg">
<h1 style="color: green;">SALON PROFILE</h1>
<form action="#" method="post" enctype="multipart/form-data">
<?php
while ($row = mysqli_fetch_array($result)) {
?>
<table border="2" width="10%">
    <img src="uploads/<?php echo $row['image']; ?>" alt="" height="281" width="246" style="padding-left: 430px; margin-bottom: -325px;"/>
    <tr><td>Owner Name: <?php echo $row['owner_name']; ?></td></tr>
    <tr><td>Salon Name: <?php echo $row['salon_name']; ?></td></tr>
    <tr><td>Address: <?php echo $row['salon_address']; ?></td></tr>
    <tr><td>City: <?php echo $row['city']; ?></td></tr>
    <tr><td>District: <?php echo $row['Dis_name']; ?></td></tr>
    <tr><td>Mobile: <?php echo $row['salon_contact']; ?></td></tr>
    <tr><td>Email: <?php echo $row['owner_email']; ?></td></tr>
    <tr><td>Specialization: <?php echo $row['Cat_name']; ?></td></tr>
    <tr>
        <td><a href="delete_salon.php?uid=<?php echo $row['id']; ?>" onclick="return confirm('Are you sure?')">
            <img src="images/DeleteRed.png" style="width:54px"></a>
        </td>
    </tr>
    <tr>
        <td><a href="admin_salon_view.php"><img src="images/fleche.png" width="35px" style="padding-left: 370px;"> Back To Previous Page</a></td>
    </tr>
</table>
<?php
}
?>
</form>
</body>
</html>
<style>
table {
    border-collapse: collapse;
    width: 100%;
}

th, td {
    text-align: left;
    padding: 8px;
}

tr:nth-child(even) {
    background-color: #f2f2f2;
}

th {
    background-color: #4CAF50;
    color: white;
}
</style>
