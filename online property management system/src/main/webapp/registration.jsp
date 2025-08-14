<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*,com.oreilly.servlet.*,java.util.*,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<%@ include file="headlink.jsp" %>
</head>
<body>
<%@ include file="header.jsp" %>
<section class="breadcrumb blog_bg24">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="breadcrumb_iner">
                        <div class="breadcrumb_iner_item">
                            <h2 style="text-shadow : 2px 2px black;"> Customer </h2>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    
<section class="m=6">
<div class="container">

<div class="col-md-4">
  <form class="form-contact contact_form" enctype="multipart/form-data" action="registrationformprocess.jsp" method="post" >
    	  <input class="form-control placeholder hide-on-focus mb-3 mt-2" name="fullname" id="fullname" type="text" placeholder="Enter fullname" required>
    	  <input class="form-control placeholder hide-on-focus mb-3" name="phoneno" pattern="[6-9]{1}[0-9]{9}" id="phoneno" type="tel" placeholder="Enter Phone number" required>
          <input class="form-control placeholder hide-on-focus mb-2" name="DOB" id="DOB" type="Date" placeholder="Enter DOB" required>
          <input class="form-control placeholder hide-on-focus mb-2" name="email" id="email" type="email" placeholder="Enter Email Address" required>
          <input class="form-control placeholder hide-on-focus mb-3" name="password" id="password" type="password" placeholder="Enter Password" required>
       	  <input class="form-control placeholder hide-on-focus mb-2" name="address" id="address" type="text" placeholder="Enter Address" required>
       	  <input class="form-control placeholder hide-on-focus mb-2" name="city" id="city" type="text" placeholder="Enter city" required>
       	  <input class="form-control placeholder hide-on-focus mb-2" name="pincode" id="pincode" type="tel" maxlength="6" placeholder="Enter Pincode" required>
   		  <input class="form-control placeholder hide-on-focus mb-2" type="file" name="filename" accept=".jpeg,.jgp,.png" required/>
          <button type="submit" class="button button-contactForm mb-3">Submit</button>
           <a href="customer.jsp" class="button button-contactForm mb-3">Back</a> 
  </form>
  </div>
  </div>



</section>
<%@ include file="footer.jsp" %>
<%@ include file="script.jsp" %>
</body>
</html>