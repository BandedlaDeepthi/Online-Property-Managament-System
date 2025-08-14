<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*,com.oreilly.servlet.*,java.util.*,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>

<%@ include file="connect.jsp"  %>
<%
String email=request.getParameter("email");
String password=request.getParameter("pass");

	
	try{
		
		
	PreparedStatement ps=con.prepareStatement("select * from property where email=? and pass=?");
	ps.setString(1,email);
	ps.setString(2,password);
	rs=ps.executeQuery();
	int count=0;
	String accept="accepted";
	String reject="rejected";		
	while(rs.next())
	{
		count++;
		String status=rs.getString(12);
		session.setAttribute("email",email);
		if(status.equals(accept))
		{
			session.setAttribute("email",email);
			%>
				<script>alert("Login Successfully")</script>
				<jsp:include page ="customerhome.jsp"></jsp:include>
			<%
		}
		else if(status.equals(reject))
		{  
			%>
			<script>alert("Your Account is Rejected By Admin")</script>
			<jsp:include page="customer.jsp"></jsp:include>
			<%
		}
		else
		{
			%>
				<script>alert("Your Account is On Hold !.Please Wait until Admin Response.")</script>
				<jsp:include page="customer.jsp"></jsp:include>
			<%
			
		}
	}
		if(count==0)
		{
			%>
			<script>alert("Please Enter Correct Email and Password")</script>
			<jsp:include page="customer.jsp"></jsp:include>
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