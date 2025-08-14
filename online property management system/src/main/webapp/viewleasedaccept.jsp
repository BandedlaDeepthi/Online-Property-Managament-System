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
	   String email=request.getParameter("email");
	   int plotid=Integer.parseInt(request.getParameter("id"));
	String status="accepted";
	PreparedStatement ps=con.prepareStatement("update lease set status=? where email=? and plotid=?");
	ps.setString(1,status);
	ps.setString(2,email);
	ps.setInt(3,plotid);
	int rows=ps.executeUpdate();
	if(rows>0)
	{
		
		String leased="leased";
		PreparedStatement ps1=con.prepareStatement("update properties set status=? where pid=?");
		ps1.setString(1,leased);
		ps1.setInt(2,plotid);
		int row=ps1.executeUpdate();
		if(row>0)
		{
			%><script>alert("Successfully Accepted.")</script>
			<jsp:include page="viewleased.jsp"></jsp:include>
			<% 
		
		}
		else
		{
			%><script>alert("Successfully Rejected.")</script>
			<jsp:include page="viewleased.jsp"></jsp:include>
			<% 
		}
		
		
		
	}
	else
	{
		%><script>alert("Something went Wrong.")</script>
		<jsp:include page="viewleased.jsp"></jsp:include>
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