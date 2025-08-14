<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%@ include file="connect.jsp" %>
<%
try{
	String fullname=request.getParameter("name");
	String email=request.getParameter("email");
	String subject=request.getParameter("subject");
	String message=request.getParameter("message");
	PreparedStatement ps=con.prepareStatement("insert into contact(fullname,email,subject,message) value(?,?,?,?)");
	ps.setString(1,fullname);
	ps.setString(2,email);
	ps.setString(3,subject);
	ps.setString(4,message);
	int rows=0;
	rows=ps.executeUpdate();
	if(rows>0)
	{
		%>
		<script>alert("message sent")</script>
		<jsp:include page="index.jsp"/>
		<% 
	}
	else
	{
		%><script>alert("message not sent")</script>
		<jsp:include page="contact.jsp"/><%
		
	}
}
	catch(Exception e)
{
	e.printStackTrace();
}
%>
</body>
</html>