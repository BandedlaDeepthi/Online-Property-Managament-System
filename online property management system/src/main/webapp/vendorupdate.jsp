<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*,com.oreilly.servlet.*,java.util.*,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<%@ include file="headlink.jsp" %>
</head>
<body>
<%@ include file="vendorheader.jsp" %>
	<section class="breadcrumb blog_bg24">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="breadcrumb_iner">
                        <div class="breadcrumb_iner_item">
                            <h2 style="text-shadow : 2px 2px black;"> Update</h2>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <%@ include file="connect.jsp"%>
    <% 
    String email=request.getParameter("email");
    try{
    PreparedStatement ps=con.prepareStatement("select * from vendor where email=?");
   ps.setString(1,email);
	rs=ps.executeQuery();
    if(rs.next())
    {	
    	%>
    	<section class="m=6">
    	<div class="container">

    	<div class="col-md-4">
    	  <form class="form-contact contact_form"  action="vendorupdateprocess.jsp" method="post" >
    	    	  <input class="form-control placeholder hide-on-focus mb-3 mt-2" name="fullname" id="fullname" type="text" placeholder="Enter fullname" value="<%=rs.getString(2)%>" required>
    	    	  <input class="form-control placeholder hide-on-focus mb-3" name="phoneno" pattern="[6-9]{1}[0-9]{9}" id="phoneno" type="tel" placeholder="Enter Phone number" value="<%=rs.getLong(3)%>" required>
    	          <input class="form-control placeholder hide-on-focus mb-2" name="DOB" id="DOB" type="Date" placeholder="Enter DOB" value="<%=rs.getDate(4)%>" required>
    	          <input class="form-control placeholder hide-on-focus mb-2" name="email" id="email" type="email" placeholder="Enter Email Address" value="<%=rs.getString(5)%>"  required>
    	       	  <input class="form-control placeholder hide-on-focus mb-2" name="address" id="address" type="text" placeholder="Enter Address" value="<%=rs.getString(7)%>" required>
    	       	  <input class="form-control placeholder hide-on-focus mb-2" name="city" id="city" type="text" placeholder="Enter city" value="<%=rs.getString(8)%>"  required>
    	       	  <input class="form-control placeholder hide-on-focus mb-2" name="pincode" id="pincode" type="tel" maxlength="6" placeholder="Enter Pincode" value="<%=rs.getLong(9)%>" required>
    	          <button type="submit" class="button button-contactForm mb-3">Submit</button>
    	           
    	  </form>
    	  <%
    }
    }
     catch(Exception e)
    {
    	e.printStackTrace();
    }%>
    </div>
    	  </div>
    	</section>
    	<%@ include file="footer.jsp" %>
<%@ include file="script.jsp" %>	
}
</body>
</html>