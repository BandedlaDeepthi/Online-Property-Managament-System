<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<%@ include file="headlink.jsp" %>
</head>
<body>
<%@include file="customerheader.jsp" %>
 	<section class="breadcrumb blog_bg16">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="breadcrumb_iner">
                        <div class="breadcrumb_iner_item">
                            <h2 style="text-shadow : 2px 2px black;"> Change Password</h2>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <section class="md-3">
    <div class="col-md-5">
<form class="form-contact contact_form" action="customerchangepasswordprocess.jsp" method="post">

<%
       String email=(String)session.getAttribute("email");
%>
		  <input class="form-control placeholder hide-on-focus mb-2 mt-2" name="email" id="email" type="text" placeholder="Enter Email Address" readonly value="<%=email%>" required>
          <input class="form-control placeholder hide-on-focus mb-3" name="oldpassword" id="oldpassword" type="password" placeholder="Enter Old Password"  required>
       	  <input class="form-control placeholder hide-on-focus mb-3" name="newpassword" id="newpassword" type="password" placeholder="Enter New Password" required>
       	<input type="submit" value="Submit" class="button button-contactForm mb-3"/>
           
       
</form>
</div>
  <%@ include file="footer.jsp" %>
<%@ include file="script.jsp" %>
</body>
</html>