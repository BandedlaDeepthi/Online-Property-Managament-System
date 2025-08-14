<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.* ,java.sql.Date ,com.oreilly.servlet.*,java.util.*,java.io.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
	<%
	String email=request.getParameter("email");
	String status="rejected";
	Connection con=null;
	ResultSet rs=null;
try{
	Class.forName("com.mysql.jdbc.Driver");  
	con=DriverManager.getConnection("jdbc:mysql://localhost:3307/dreamers","root","root");

	PreparedStatement ps=con.prepareStatement("update property set status=? where email=?");
	ps.setString(1,status);
	ps.setString(2,email);
	int rows=0;
	rows=ps.executeUpdate();
	if(rows>0)
	{
		%><script>alert("Rejected Successfully")</script>
		<jsp:include page="adminviewcustomer.jsp"></jsp:include>
		<% 
	}
	else
	{
		%><script>alert("Accepted Successfully")</script>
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