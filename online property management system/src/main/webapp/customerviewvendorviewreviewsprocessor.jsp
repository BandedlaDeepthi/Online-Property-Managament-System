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
	String email=request.getParameter("email");
	String cemail=request.getParameter("cemail");
  String comments=request.getParameter("comments");
  int rating=Integer.parseInt(request.getParameter("rating"));
  
  PreparedStatement ps=con.prepareStatement("insert into vendorviewreview (customer,vendor,comments,rating)value(?,?,?,?)");
  ps.setString(1,cemail);
  ps.setString(2,email);
  ps.setString(3,comments);
  ps.setInt(4,rating);
  int rows=0;
	rows=ps.executeUpdate();
	if(rows>0)
	{
		%>  
		<jsp:include page="customerhome.jsp"></jsp:include>
		<% 
	}
	else
	{
		%>
		<jsp:include page="customerhome.jsp"></jsp:include>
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