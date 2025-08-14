<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*,java.sql.Date,java.util.*,java.io.*"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
	<%@include file="connect.jsp" %>
	<%
	String email=request.getParameter("email");
	String fullname=request.getParameter("fullname");
    long phoneno=Long.parseLong(request.getParameter("phoneno"));
    String DOB=request.getParameter("DOB");
    Date date=Date.valueOf(DOB);
    String address=request.getParameter("address");
    String city=request.getParameter("city");
    long pincode=Long.parseLong(request.getParameter("pincode"));
    try{
    	
    	  PreparedStatement ps=con.prepareStatement("update vendor set fullname=?,phoneno=?,DOB=?,address=?,city=?,pincode=? where email=?" );
         ps.setString(1,fullname);
			ps.setLong(2,phoneno);
			ps.setDate(3,date);
			ps.setString(4,address);
			ps.setString(5,city);
         ps.setLong(6,pincode);			
			ps.setString(7,email);
			int n=ps.executeUpdate();
			if(n>0){
				session.setAttribute("email", email);
				%> 
				<script>alert("Data Updated Successfully.") </script>
				<jsp:include page="vendorviewprofile.jsp"/>
				<%
			}
		else
		{
			%>
			<script>alert("Failed to Update Data. ") </script>
			<jsp:include page="vendorviewprofile.jsp"/>
			<% 
		}
		
	}
	catch(Exception e)
	{
		e.printStackTrace();
	}

	
	
	
	
	%>
</body>
</html>