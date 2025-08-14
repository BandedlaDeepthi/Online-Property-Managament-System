<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<%@ include file="headlink.jsp" %>
</head>
<body>
<%@ include file="adminheader.jsp" %>
<section class="breadcrumb blog_bg27">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="breadcrumb_iner">
                        <div class="breadcrumb_iner_item">
                            <h2 style="text-shadow : 2px 2px black;"> Add Notifications </h2>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
<section class="m-5">
<div class="container">

<div class="col-md-4">
  <form class="form-contact contact_form"  action="adminaddnotificationsprocess.jsp" method="post" >
    	  <input class="form-control placeholder hide-on-focus mb-3 mt-2" name="title" type="text" placeholder="Enter Title" required>
    	  <input class="form-control placeholder hide-on-focus mb-3" name="description"  type="text" placeholder="Enter Description" required>
    	  <button type="submit" class="button button-contactForm mb-3">Submit</button>
     </form>
  </div>
  </div>
</section>
<%@ include file="footer.jsp" %>
<%@ include file="script.jsp" %>	  
</body>
</html>