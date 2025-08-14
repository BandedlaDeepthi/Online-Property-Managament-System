<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*,com.oreilly.servlet.*,java.util.*,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
	<%@ include file="connect.jsp" %>
<%
String selleremail=request.getParameter("selleremail");
long pid=Long.parseLong(request.getParameter("pid"));
String address=request.getParameter("address");
String buyeremail=request.getParameter("buyeremail");
long buyerphoneno=Long.parseLong(request.getParameter("buyermobileno"));
String date=request.getParameter("date");
Date date1=Date.valueOf(date);
String time=request.getParameter("time");
String description=request.getParameter("description");


	try{
		
		PreparedStatement ps=con.prepareStatement("insert into visitsite(pid,selleremail,address,buyeremail,buyermobileno,date1,time,description) values(?,?,?,?,?,?,?,?)");
		ps.setLong(1,pid);
		ps.setString(2,selleremail);
		ps.setString(3,address);
		ps.setString(4,buyeremail);
		ps.setLong(5,buyerphoneno);
	    ps.setString(6,date);
	    ps.setString(7,time);
	    ps.setString(8,description);
	    int n=ps.executeUpdate();
	    
	    if(n==1){
	    	
	   	 out.println("Data Insereted.");

	   	 %>
	   	 <jsp:forward page="customerviewallproperty.jsp"></jsp:forward>
	   	 <% 
	    }else{
	   	 %>
	   	 out.println("Failed to Tnsert Data.");
	   	 <jsp:include page="visitsite.jsp"></jsp:include>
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