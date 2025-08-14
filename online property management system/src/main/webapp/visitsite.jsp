<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<%@ include file="headlink.jsp" %>
</head>
<body>
<%@ include file="customerheader.jsp" %>
<section class="breadcrumb blog_bg32">
      <div class="container">
         <div class="row">
            <div class="col-lg-12">
               <div class="breadcrumb_iner">
                  <div class="breadcrumb_iner_item">
                     <h2 style="text-shadow : 2px 2px black;">Visit site</h2>
                  </div>
               </div>
            </div>
         </div>
      </div>
   </section>
 
 <section class="m-5">
 
 <%
  long id=Long.parseLong(request.getParameter("pid"));
 String email=request.getParameter("email");
  String bemail=(String)session.getAttribute("email");
  
  %>

<div class="container">

<div class="col-md-4 mt=5">
  <form class="form-contact contact_form" action="visitsiteprocess.jsp" method="post" >
    
          <input class="form-control placeholder hide-on-focus mb-2" name="selleremail" id="selleremail" type="email" value="<%=email%>" readonly required>
          <input class="form-control placeholder hide-on-focus mb-2" name="pid" id="pid" type="number" value="<%=id%>" readonly required>
          
          <input class="form-control placeholder hide-on-focus mb-3" name="address" id="address" type="text" placeholder="Enter Address" required>
           <input class="form-control placeholder hide-on-focus mb-3" name="buyeremail" id="buyeremail" type="text" value="<%=bemail %>" readonly placeholder="Enter Buyer Email Id" required>
           <input class="form-control placeholder hide-on-focus mb-3" name="buyermobileno" pattern="[6-9]{1}[0-9]{9}" id="buyermobileno" type="tel" placeholder="Enter Buyer Mobile No" required>
           <input class="form-control placeholder hide-on-focus mb-3" name="date" id="date" type="date" required>
           <input class="form-control placeholder hide-on-focus mb-3" name="time" id="time" type="time" required>
           <input class="form-control placeholder hide-on-focus mb-3" name="description" id="description" type="text" placeholder="Enter Description" required>
                  <input type="submit" class="btn btn-info"/> 
           
  </form>
  </div>
  </div>
  </section>
  <%@ include file="footer.jsp" %>
<%@ include file="script.jsp" %>
</body>
</html>