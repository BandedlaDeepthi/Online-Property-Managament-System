<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.* ,java.sql.Date ,com.oreilly.servlet.*,java.util.*,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>customers Accept</title>
</head>
<body>
	<%@ include file="connect.jsp"%>
	<%
	try{
	   String email=request.getParameter("buyer");
	   int plotid=Integer.parseInt(request.getParameter("id"));
	String status="accepted";
	PreparedStatement ps=con.prepareStatement("Update visitsite set status=? where buyeremail=? and pid=?");
	ps.setString(1,status);
	ps.setString(2,email);
	ps.setInt(3,plotid);
	int rows=ps.executeUpdate();
	if(rows>0)
	{
		%><script>alert("Accepted Successfully. ")</script>
		<jsp:include page="customerviewmyproperty.jsp"></jsp:include>
		<% 
	}
	else
	{
		%><script>alert("Something Went Wrong.Please Try Again.")</script>
		<jsp:include page="customerviewmyproperty.jsp"></jsp:include>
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