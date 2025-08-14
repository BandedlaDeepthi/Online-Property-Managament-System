<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.* ,java.sql.Date ,com.oreilly.servlet.*,java.util.*,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Accept</title>
</head>
<body>
	<%@ include file="connect.jsp"%>
	<%
	String email=request.getParameter("email");
	String status="accepted";
	
try{


	PreparedStatement ps=con.prepareStatement("update property set status=? where email=?");
	ps.setString(1,status);
	ps.setString(2,email);
	int rows=0;
	rows=ps.executeUpdate();
	if(rows>0)
	{
		%><script>alert("Accepted Successfully.")</script>
		<jsp:include page="adminviewcustomer.jsp"></jsp:include>
		<% 
	}
	else
	{
		%><script>alert("Rejected Successfully. ")</script>
		<jsp:include page="adminviewcustomer.jsp"></jsp:include>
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