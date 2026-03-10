<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>ST FITNESS</title>

<link rel="stylesheet" href="style.css">
<link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">

<style>

.footer{
background:#2f2945;
padding:30px;
text-align:center;
color:white;
}

.footer__socials{
list-style:none;
display:flex;
justify-content:center;
gap:20px;
margin-top:15px;
}

.footer__socials li a{
width:45px;
height:45px;
background:white;
color:#2f2945;
display:flex;
align-items:center;
justify-content:center;
border-radius:50%;
font-size:20px;
text-decoration:none;
}

.footer__socials li a:hover{
background:orange;
color:white;
}

</style>

</head>

<body>

<header>

<div class="hed-contenar">

<div class="heder-img">
<img src="image/ChatGPT Image Jan 11, 2026, 01_23_51 PM.png" class="logo">
</div>

<div class="hedr-msg">
<h1>ST FITNESS</h1>
<p>Build Your Body. Build Your Confidence.</p>
</div>

</div>

</header>


<nav>

<a href="index.jsp">Home</a>
<a href="About.html">About</a>
<a href="Services.html">Services</a>
<a href="contact.html">Contact</a>
<a href="supplements.html">Supplements</a>

<%
if(session.getAttribute("user")==null){
%>

<a href="registration.html">Registration</a>

<%
}else{
%>

<a href="logout">Logout</a>

<%
}
%>

</nav>


<section class="hero">

<h2>Welcome ST Fitness GYM</h2>
<p>Best place to get fit and strong</p>

<%

String user=(String)session.getAttribute("user");

if(user!=null){

Class.forName("org.postgresql.Driver");

Connection con=DriverManager.getConnection(
"jdbc:postgresql://localhost:5432/stfitness",
"postgres",
"8208"
);

PreparedStatement ps=con.prepareStatement(
"SELECT * FROM members WHERE fullname=? ORDER BY id DESC LIMIT 1"
);

ps.setString(1,user);

ResultSet rs=ps.executeQuery();

if(rs.next()){
%>

<h3 style="color:orange;">Membership Active ✔</h3>

<p>Plan : <%=rs.getString("plan")%></p>
<p>Start Date : <%=rs.getDate("start_date")%></p>
<p>End Date : <%=rs.getDate("end_date")%></p>

<%
}
else{
%>

<button onclick="window.location.href='join.html'">Join Now</button>

<%
}

con.close();

}
else{
%>

<button onclick="window.location.href='login.html'">Login to Join</button>

<%
}
%>

</section>


<section class="section">

<h2>ST Fitness GYM</h2>

<p>
ST Fitness GYM helps you achieve your fitness goals with modern equipment and expert trainers.
</p>

</section>


<section class="section services">

<h2>Our Services</h2>

Weight Training<br><br>
Cardio Training<br><br>
Yoga Classes<br><br>
Diet Guidance<br><br>

</section>


<section class="section">

<h2>Membership Plans</h2>

<p>1 Month – ₹1500</p>
<p>3 Months – ₹3500</p>
<p>6 Months – ₹6500</p>
<p>12 Months – ₹11000</p>

</section>


<footer class="footer">

<p>© 2026 ST FITNESS. All Rights Reserved.</p>

<ul class="footer__socials">

<li><a href="#"><i class="ri-facebook-fill"></i></a></li>
<li><a href="#"><i class="ri-telegram-fill"></i></a></li>
<li><a href="#"><i class="ri-instagram-line"></i></a></li>
<li><a href="#"><i class="ri-youtube-fill"></i></a></li>

</ul>

</footer>

</body>
</html>