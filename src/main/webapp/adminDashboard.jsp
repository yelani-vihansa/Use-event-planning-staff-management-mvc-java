<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset='utf-8'>
    <meta http-equiv='X-UA-Compatible' content='IE=edge'>
    <title>Page Title</title>
    <meta name='viewport' content='width=device-width, initial-scale=1'>
    <link rel='stylesheet' type='text/css' media='screen' href='https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css'/>
    
    <link rel="stylesheet" href="admin.css">
</head>
<body>

    <!--sidebar division-->
    <div class="sidebar">
        <div class="logo"></div>
        <ul class="menu">
             <li class="active"> 
                <a href="#" >
                <i class="fas fa-tachometer-alt "></i>
                <span>Dashboard</span>
                </a>  
                  
             </li>

             <li> 
                <a href="# ">
                    <i class="fa-sharp fa-solid fa-address-card"></i>
                <span>Profile</span>
                </a>                   
             </li>

             <li> 
                <a href="insert.jsp">
                    <i class="fa-solid fa-user"></i>
                <span>Add Staff</span>
                </a>    
             </li>

             <li> 
                <a href="# ">
                    <i class="fa-sharp fa-regular fa-calendar"></i>
                <span>Edit Events</span>
                </a>    
             </li> 

             <li> 
                <a href="# ">
                    <i class="fa-solid fa-bell-concierge"></i>
                <span>Edit  Services</span>
                </a>    
             </li>

             <li> 
                <a href="# ">
                    <i class="fa-regular fa-bookmark"></i> 
                <span>Reservations</span>
                </a>    
             </li>

             <li class="logout"> 
                <a href="# ">
                    <i class="fa-solid fa-right-from-bracket"></i>
                <span>Logout</span>
                </a>    
             </li>
        </ul>
    </div>
    

    <!---**-->

    <div class="main-content">
        <div class="header-wrap">
            <div class="header-title">
                <span>Admin</span>
                <h1>Dashboard</h1>
            </div>
            <div class="User-info">
                <div class="search-box">
                    <i class="fa-solid fa-magnifying-glass"></i>
                    <input type="text" placeholder="search" />
                </div>
                
                <img src="${pageContext.request.contextPath}/adminimage/images.jpeg" alt=""/>
            </div>
        </div>

        <!-- Dark mode  button -->
         <div class="dark">
        <i class="fa-solid fa-moon" id="darkModeToggle" style="cursor: pointer;"></i>
        <br><h6>dark mode</h6>
        </div>

         <!--cards--> 
         <div class="card-container">
            <h3 class="main-title">EventVista Data</h3>
            <div class="card-wrap">
                <div class="payment-card light-red">
                    <div class="card-headder"></div>
                    <div class="amount">
                        <span class="title">
                            Payment amount <br>
                        </span>
                        <span class="amount-value">$800.00</span>
                    </div>
                    <i class="fa-regular fa-credit-card"></i>
                    
                    <span class="card-detail">** ** ** 1234</span>
                </div>

                <!---->
                <div class="payment-card light-purple">
                    <div class="card-headder"></div>
                    <div class="amount">
                        <span class="title">
                            Users <br>
                        </span>
                        <span class="amount-value">300</span>
                    </div>
                    <i class="fa-solid fa-person dark-purple"></i>
                 </div>


                 <div class="payment-card light-green">
                    <div class="card-headder"></div>
                    <div class="amount">
                        <span class="title">
                            Events <br>
                        </span>
                        <span class="amount-value">12</span>
                    </div>
                    <i class="fa-solid fa-gift dark-green"></i>
                 </div>

                 <div class="payment-card light-blue">
                    <div class="card-headder"></div>
                    <div class="amount">
                        <span class="title">
                            Reservations <br>
                        </span>
                        <span class="amount-value">32</span>
                    </div>
                    <i class="fa-solid fa-ticket dark-blue"></i>
                 </div>
                
            </div>

         </div>
    </div>


    <script src="admin.js"></script>

    

</body>
</html>