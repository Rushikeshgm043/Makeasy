<?php 
include 'salon_header.php';
include 'dbconnect.php';
?>
<html>
<head>
    <title>Salon Home</title>
    <link rel="stylesheet" type="text/css" href="styles.css">
    <script src="js/jquery.wmuSlider.js"></script> 
</head>
<body>
    <marquee><b><font size="5">Welcome to you <?php echo htmlspecialchars($_SESSION['username']);?></b></font></marquee>
    <div class="clear"></div>

    <div class="slider">
        <div class="wrap">
            <div class="slider_top">         
                <div class="slider_left">
                    <div class="wmuSlider example2">
                        <div class="wmuSliderWrapper">
                            <article><img src="images/staff-home-1.jpeg" alt="Salon Home Image 1" /></article>
                        </div>                      
                    </div>
                </div>
                <div class="slider_right">
                    <img src="images/staff-home-2.jpeg" alt="Salon Home Image 2" style="height: 370px;"/>
                    <div class="sliderright-text"></div>
                </div>
            </div>       
        </div>
    </div>

    <?php include 'footer.php'; ?>
</body>
</html>
