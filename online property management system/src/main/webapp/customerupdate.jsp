<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*,com.oreilly.servlet.*,java.sql.Date.*,java.util.*,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<%@ include file="headlink.jsp" %>
<body>
<%@ include file="customerheader.jsp" %>
 	<section class="breadcrumb blog_bg30">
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
<form enctype="multipart/form-data" action="customerupdateprocess.jsp" method="post" >
<div class="col-lg-4 mt-3">
 <%
	String email=request.getParameter("email");
try{
	Connection con=null;
	
	ResultSet rs=null;

	Class.forName("com.mysql.jdbc.Driver");  
	con=DriverManager.getConnection("jdbc:mysql://localhost:3307/dreamers","root","root");
	
	PreparedStatement ps=con.prepareStatement("select * from property where email=?");
   ps.setString(1,email);
	rs=ps.executeQuery();
    if(rs.next())
    {
    	%>
    	
  	  <input class="form-control placeholder hide-on-focus mb-2"   name="fullname" id="fullname" type="text" placeholder="Enter fullname" value="<%=rs.getString(2)%>" required>
  	  <input class="form-control placeholder hide-on-focus mb-2"  name="phoneno" pattern="[6-9]{1}[0-9]{9}" id="phoneno" type="tel" placeholder="Enter Phone number" value="<%=rs.getLong(3)%>" required>
        <input class="form-control placeholder hide-on-focus mb-2"  name="DOB" id="DOB" type="Date" placeholder="Enter DOB" value="<%=rs.getDate(4)%>"required>
        <input class="form-control placeholder hide-on-focus mb-2"   name="email" id="email" type="email" placeholder="Enter Email Address" readonly value="<%=email%>" required>
     	  <input class="form-control placeholder hide-on-focus mb-2"  name="address" id="address" type="text" placeholder="Enter Address" value="<%=rs.getString(7)%>" required>
     	  <input class="form-control placeholder hide-on-focus mb-2" name="city" id="city" type="text" placeholder="Enter city" value="<%=rs.getString(8)%>" required>
     	  <input class="form-control placeholder hide-on-focus mb-2" name="pincode" id="pincode" type="tel" maxlength="6" placeholder="Enter Pincode" value="<%=rs.getLong(9)%>" required>
 		  <input class="form-control placeholder hide-on-focus mb-2" type="file" name="filename" accept=".jpeg,.jgp,.png" />
        <button type="submit" class="button button-contactForm mb-3">Submit</button>
        <%
    }
}
    catch(Exception e)
    {
    	e.printStackTrace();
    }
        	
        	
 %>   
 </div>     
</form>
<%@ include file="footer.jsp" %>
<%@ include file="script.jsp" %>
</body>
</html>