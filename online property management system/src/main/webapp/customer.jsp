<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*,com.oreilly.servlet.*,java.util.*,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<%@ include file="headlink.jsp" %>
</head>
<body>
<%@ include file="header.jsp" %>
<section class="breadcrumb blog_bg1">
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
    
<section class="m-5">

<div class="container">

<div class="col-md-4">
  <form class="form-contact contact_form" action="customerformprocess.jsp" method="post" >
    
          <input class="form-control placeholder hide-on-focus mb-2" name="email" id="email" type="email" placeholder="Enter email address" required>
          <input class="form-control placeholder hide-on-focus mb-3" name="pass" id="pass" type="password" placeholder="Enter password" required>
       
              <button type="submit" class="button button-contactForm">Login</button>
        <a class="button button-contactForm" href="registration.jsp">Registration</a>   
  </form>
  </div>
  </div>
  </section>
  <%@ include file="footer.jsp" %>
<%@ include file="script.jsp" %>
  
</body>
</html>