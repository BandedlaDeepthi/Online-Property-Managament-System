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
	   String email=request.getParameter("buyer");
	   int plotid=Integer.parseInt(request.getParameter("id"));

	String status="rejected";
try{


	PreparedStatement ps=con.prepareStatement("update visitsite set status=? where buyeremail=? and pid=?");
	ps.setString(1,status);
	ps.setString(2,email);
	ps.setInt(3,plotid);
	int rows=0;
	rows=ps.executeUpdate();
	if(rows>0)
	{
		%><script>alert("you Rejected Visitor")</script>
		<jsp:include page="customerviewmyproperty.jsp"></jsp:include>
		<% 
	}
	else
	{
		%><script>alert("you Accepted visitor")</script>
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