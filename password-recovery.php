<?php session_start();
error_reporting(0);
include_once('includes/config.php');
// Code for User login
if(isset($_POST['submit']))
{
$username=$_POST['emailid'];
$cnumber=$_POST['phoneno'];
$newpassword=md5($_POST['inputPassword']);
$ret=mysqli_query($con,"SELECT id FROM users WHERE email='$username' and contactno='$cnumber'");
$num=mysqli_num_rows($ret);
if($num>0)
{
$query=mysqli_query($con,"update users set password='$newpassword' WHERE email='$username' and contactno='$cnumber'");

echo "<script>alert('Đặt lại mật khẩu thành công.');</script>";
echo "<script type='text/javascript'> document.location ='login.php'; </script>";
}else{
echo "<script>alert('Email hoặc số điện thoại đăng ký không hợp lệ');</script>";
echo "<script type='text/javascript'> document.location ='password-recovery.php'; </script>";
}
}
?>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
        <meta name="description" content="" />
        <meta name="author" content="" />
        <title>Mua Sắm | Khôi Phục Mật Khẩu</title>
        <!-- Favicon-->
        <link rel="icon" type="image/x-icon" href="assets/favicon.ico" />
        <!-- Bootstrap icons-->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.5.0/font/bootstrap-icons.css" rel="stylesheet" />
        <!-- Core theme CSS (includes Bootstrap)-->
        <link href="css/styles.css" rel="stylesheet" />
        <script src="js/jquery.min.js"></script>
       <!--  <link href="css/bootstrap.min.css" rel="stylesheet" /> -->
             <script type="text/javascript">
function valid()
{
 if(document.passwordrecovery.inputPassword.value!= document.passwordrecovery.cinputPassword.value)
{
alert("Mật khẩu và xác nhận mật khẩu không khớp!!");
document.passwordrecovery.cinputPassword.focus();
return false;
}
return true;
}
</script>
    </head>
<style type="text/css">
    input { border:solid 1px #000;

    }

</style>
    <body>
<?php include_once('includes/header.php');?>
        <!-- Header-->
        <header class="bg-dark py-5">
            <div class="container px-4 px-lg-5 my-5">


                <div class="text-center text-white">
                    <h1 class="display-4 fw-bolder">Khôi Phục Mật Khẩu Người Dùng</h1>
                   <!--  <p class="lead fw-normal text-white-50 mb-0">Login is required to make the order</p> -->
                </div>

            </div>
        </header>
        <!-- Section-->
        <section class="py-5">
            <div class="container px-4  mt-5">
     

<form method="post" name="passwordrecovery" onSubmit="return valid();">

       <div class="row mt-3">
         <div class="col-2">Email</div>
         <div class="col-6"><input type="email" name="emailid" id="emailid" class="form-control"  required>
         </div>
          
     </div>

         <div class="row mt-3">
         <div class="col-2">Số ĐT Đăng Ký</div>
         <div class="col-6"><input type="text" name="phoneno" id="phoneno" class="form-control" required>
         </div>
          
     </div>


          <div class="row mt-3">
         <div class="col-2">Mật Khẩu</div>
         <div class="col-6"><input type="password" name="inputPassword" id="inputPassword" class="form-control" required></div>
     </div>

               <div class="row mt-3">
         <div class="col-2">Xác Nhận Mật Khẩu</div>
         <div class="col-6"><input type="password" name="cinputPassword" id="cinputPassword" class="form-control" required></div>
     </div>

               <div class="row mt-3">
                 <div class="col-4">&nbsp;</div>
         <div class="col-6"><input type="submit" name="submit" id="submit" class="btn btn-primary" value="Gửi" required></div>
     </div>
 </form>
              
            </div>

 
</div>
        </section>
        <!-- Footer-->
   <?php include_once('includes/footer.php'); ?>
        <!-- Bootstrap core JS-->
        <script src="js/bootstrap.bundle.min.js"></script>
        <!-- Core theme JS-->
        <script src="js/scripts.js"></script>
    </body>
</html>
