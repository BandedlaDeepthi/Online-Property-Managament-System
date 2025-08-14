<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<%@ include file="headlink.jsp" %>
</head>
<body>
    <%@ include file="vendorheader.jsp" %>
    <%@ include file="connect.jsp" %>
<section class="breadcrumb blog_bg41">
      <div class="container">
         <div class="row">
            <div class="col-lg-12">
               <div class="breadcrumb_iner">
                  <div class="breadcrumb_iner_item">
                     <h2 style="text-shadow : 2px 2px black;">Profile Update</h2>
                  </div>
               </div>
            </div>
         </div>
      </div>
   </section>
   <%
   
   String email=(String)session.getAttribute("email");
   %>
   
   <section  style="text-align:center">
   <div class="mt-5 mb-5 container">
   <h1>Profile Photo</h1>
</div>
    <img src="vendordisplay.jsp?temp=<%=email%>" alt="vendor Photo" style="width:80vh;height:80vh;"/>
      <form class="form-contact contact_form" enctype="multipart/form-data" action="vendorprofileupdateprocess.jsp" method="post" >
      	<div align="center" class="mb-3">
      	<input class="form-control placeholder hide-on-focus mb-2 mt-3 col-md-4" type="file" name="filename" accept=".jpeg,.jgp,.png" required/>
      	</div>
          <button type="submit" class="button button-contactForm mb-3">Submit</button> 
    </form>
   </section>
 
   <%@ include file="footer.jsp" %>
   <%@ include file="script.jsp" %>
 
   
   
   
</body>
</html>