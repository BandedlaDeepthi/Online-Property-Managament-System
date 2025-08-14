<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%@ include file="connect.jsp"%>
<%
String title=request.getParameter("title");
String description=request.getParameter("description");

	try
	{
		PreparedStatement ps=con.prepareStatement("insert into adminaddnotifications(title,description) values(?,?)");
		ps.setString(1,title);
		ps.setString(2,description);
	    int count=0;
		count=ps.executeUpdate();
		
		if(count>0)
		{  
			%>
			<script>alert("Message sent Successfully")</script>
			<jsp:include page="adminhome.jsp"/>
			
			<%
		}
		else
		{
			
			%>
			<script>alert("Failed to Send Message.Please Try Again.")</script>
			<jsp:include page = "adminhome.jsp"/>
			<%
		}
	}
catch (Exception e)
{
	e.printStackTrace();
}
%>
</body>
</html>