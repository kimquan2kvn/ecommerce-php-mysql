<?php 
session_start();
error_reporting(0);
include('includes/config.php');
if(strlen($_SESSION['login'])==0)
    {   
header('location:login.php');
}
else{
	if (isset($_POST['submit'])) {

		mysqli_query($con,"update orders set 	paymentMethod='".$_POST['paymethod']."' where userId='".$_SESSION['id']."' and paymentMethod is null ");
		unset($_SESSION['cart']);
		header('location:order-history.php');

	}
?>
<!DOCTYPE html>
<html lang="en">
	<head>
		<!-- Meta -->
		<meta charset="utf-8">
		<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
		<meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=no">
		<meta name="description" content="">
		<meta name="author" content="">
	    <meta name="keywords" content="MediaCenter, Template, eCommerce">
	    <meta name="robots" content="all">

	    <title>Cổng Mua Sắm | Phương Thức Thanh Toán</title>
	    <link rel="stylesheet" href="assets/css/bootstrap.min.css">
	    <link rel="stylesheet" href="assets/css/main.css">
	    <link rel="stylesheet" href="assets/css/red.css">
	    <link rel="stylesheet" href="assets/css/owl.carousel.css">
		<link rel="stylesheet" href="assets/css/owl.transitions.css">
		<!--<link rel="stylesheet" href="assets/css/owl.theme.css">-->
		<link href="assets/css/lightbox.css" rel="stylesheet">
		<link rel="stylesheet" href="assets/css/animate.min.css">
		<link rel="stylesheet" href="assets/css/rateit.css">
		<link rel="stylesheet" href="assets/css/bootstrap-select.min.css">
		<link rel="stylesheet" href="assets/css/config.css">
		<link href="assets/css/green.css" rel="alternate stylesheet" title="Green color">
		<link href="assets/css/blue.css" rel="alternate stylesheet" title="Blue color">
		<link href="assets/css/red.css" rel="alternate stylesheet" title="Red color">
		<link href="assets/css/orange.css" rel="alternate stylesheet" title="Orange color">
		<link href="assets/css/dark-green.css" rel="alternate stylesheet" title="Darkgreen color">
		<link rel="stylesheet" href="assets/css/font-awesome.min.css">
		<link href='http://fonts.googleapis.com/css?family=Roboto:300,400,500,700' rel='stylesheet' type='text/css'>
		<!-- Poppins Global Font CSS -->
		<link rel="stylesheet" href="css/poppins-global.css">
		
		<!-- Custom Payment Method Styles -->
		<style>
		.payment-methods {
			margin: 20px 0;
		}
		
		.payment-option {
			margin-bottom: 15px;
			border: 2px solid #e9ecef;
			border-radius: 8px;
			transition: all 0.3s ease;
			background: #fff;
		}
		
		.payment-option:hover {
			border-color: #007bff;
			box-shadow: 0 2px 8px rgba(0,123,255,0.15);
		}
		
		.radio-container {
			display: block;
			position: relative;
			padding: 20px;
			margin: 0;
			cursor: pointer;
			font-size: 16px;
			user-select: none;
		}
		
		.radio-container input {
			position: absolute;
			opacity: 0;
			cursor: pointer;
		}
		
		.checkmark {
			position: absolute;
			top: 25px;
			left: 20px;
			height: 20px;
			width: 20px;
			background-color: #eee;
			border-radius: 50%;
			border: 2px solid #ddd;
		}
		
		.radio-container:hover input ~ .checkmark {
			background-color: #ccc;
		}
		
		.radio-container input:checked ~ .checkmark {
			background-color: #007bff;
			border-color: #007bff;
		}
		
		.checkmark:after {
			content: "";
			position: absolute;
			display: none;
		}
		
		.radio-container input:checked ~ .checkmark:after {
			display: block;
		}
		
		.radio-container .checkmark:after {
			top: 4px;
			left: 4px;
			width: 8px;
			height: 8px;
			border-radius: 50%;
			background: white;
		}
		
		.payment-info {
			display: flex;
			align-items: center;
			margin-left: 50px;
		}
		
		.payment-icon {
			font-size: 24px;
			color: #007bff;
			margin-right: 15px;
			width: 30px;
			text-align: center;
		}
		
		.payment-text strong {
			display: block;
			color: #333;
			font-size: 16px;
			margin-bottom: 5px;
			font-weight: 600;
		}
		
		.payment-text p {
			color: #666;
			margin: 0;
			font-size: 14px;
		}
		
		.radio-container input:checked ~ .payment-info .payment-icon {
			color: #007bff;
		}
		
		.radio-container input:checked {
			background-color: #e3f2fd;
		}
		
		.payment-option:has(input:checked) {
			border-color: #007bff;
			background-color: #f8f9ff;
		}
		
		.payment-submit {
			margin-top: 30px;
			text-align: center;
		}
		
		.payment-btn {
			padding: 12px 40px;
			font-size: 16px;
			font-weight: 600;
			border-radius: 6px;
			min-width: 200px;
		}
		</style>
		
		<link rel="shortcut icon" href="assets/images/favicon.ico">
	</head>
    <body class="cnt-home">
	
		
<header class="header-style-1">
<?php include('includes/top-header.php');?>
<?php include('includes/main-header.php');?>
<?php include('includes/menu-bar.php');?>
</header>
<div class="breadcrumb">
	<div class="container">
		<div class="breadcrumb-inner">
			<ul class="list-inline list-unstyled">
				<li><a href="index.php">Trang Chủ</a></li>
				<li class='active'>Phương Thức Thanh Toán</li>
			</ul>
		</div><!-- /.breadcrumb-inner -->
	</div><!-- /.container -->
</div><!-- /.breadcrumb -->

<div class="body-content outer-top-bd">
	<div class="container">
		<div class="checkout-box faq-page inner-bottom-sm">
			<div class="row">
				<div class="col-md-12">
					<h2>Chọn Phương Thức Thanh Toán</h2>
					<div class="panel-group checkout-steps" id="accordion">
						<!-- checkout-step-01  -->
<div class="panel panel-default checkout-step-01">

	<!-- panel-heading -->
		<div class="panel-heading">
    	<h4 class="unicase-checkout-title">
	        <a data-toggle="collapse" class="" data-parent="#accordion" href="#collapseOne">
	         Chọn Phương Thức Thanh Toán Của Bạn
	        </a>
	     </h4>
    </div>
    <!-- panel-heading -->

	<div id="collapseOne" class="panel-collapse collapse in">

		<!-- panel-body  -->
	    <div class="panel-body">
	    <form name="payment" method="post">
	    <div class="payment-methods">
	    	<div class="payment-option">
	    		<label class="radio-container">
	    			<input type="radio" name="paymethod" value="COD" checked="checked">
	    			<span class="checkmark"></span>
	    			<div class="payment-info">
	    				<i class="fa fa-truck payment-icon"></i>
	    				<div class="payment-text">
	    					<strong>Thanh Toán Khi Nhận Hàng (COD)</strong>
	    					<p>Thanh toán bằng tiền mặt khi nhận hàng</p>
	    				</div>
	    			</div>
	    		</label>
	    	</div>
	    	
	    	<div class="payment-option">
	    		<label class="radio-container">
	    			<input type="radio" name="paymethod" value="Internet Banking">
	    			<span class="checkmark"></span>
	    			<div class="payment-info">
	    				<i class="fa fa-university payment-icon"></i>
	    				<div class="payment-text">
	    					<strong>Chuyển Khoản Ngân Hàng</strong>
	    					<p>Thanh toán qua Internet Banking</p>
	    				</div>
	    			</div>
	    		</label>
	    	</div>
	    	
	    	<div class="payment-option">
	    		<label class="radio-container">
	    			<input type="radio" name="paymethod" value="Debit / Credit card">
	    			<span class="checkmark"></span>
	    			<div class="payment-info">
	    				<i class="fa fa-credit-card payment-icon"></i>
	    				<div class="payment-text">
	    					<strong>Thẻ Tín Dụng / Ghi Nợ</strong>
	    					<p>Thanh toán bằng thẻ Visa, MasterCard</p>
	    				</div>
	    			</div>
	    		</label>
	    	</div>
	    </div>
	    
	    <div class="payment-submit">
	    	<input type="submit" value="Xác Nhận Thanh Toán" name="submit" class="btn btn-primary btn-lg payment-btn">
	    </div>
	    	

	    </form>		
		</div>
		<!-- panel-body  -->

	</div><!-- row -->
</div>
<!-- checkout-step-01  -->
					  
					  	
					</div><!-- /.checkout-steps -->
				</div>
			</div><!-- /.row -->
		</div><!-- /.checkout-box -->
		<!-- ============================================== BRANDS CAROUSEL ============================================== -->
<?php echo include('includes/brands-slider.php');?>
<!-- ============================================== BRANDS CAROUSEL : END ============================================== -->	</div><!-- /.container -->
</div><!-- /.body-content -->
<?php include('includes/footer.php');?>
	<script src="assets/js/jquery-1.11.1.min.js"></script>
	
	<script src="assets/js/bootstrap.min.js"></script>
	
	<script src="assets/js/bootstrap-hover-dropdown.min.js"></script>
	<script src="assets/js/owl.carousel.min.js"></script>
	
	<script src="assets/js/echo.min.js"></script>
	<script src="assets/js/jquery.easing-1.3.min.js"></script>
	<script src="assets/js/bootstrap-slider.min.js"></script>
    <script src="assets/js/jquery.rateit.min.js"></script>
    <script type="text/javascript" src="assets/js/lightbox.min.js"></script>
    <script src="assets/js/bootstrap-select.min.js"></script>
    <script src="assets/js/wow.min.js"></script>
	<script src="assets/js/scripts.js"></script>

	<!-- For demo purposes – can be removed on production -->
	
	<script src="switchstylesheet/switchstylesheet.js"></script>
	
	<script>
		$(document).ready(function(){ 
			$(".changecolor").switchstylesheet( { seperator:"color"} );
			$('.show-theme-options').click(function(){
				$(this).parent().toggleClass('open');
				return false;
			});
		});

		$(window).bind("load", function() {
		   $('.show-theme-options').delay(2000).trigger('click');
		});
	</script>
	<!-- For demo purposes – can be removed on production : End -->

	

</body>
</html>
<?php } ?>