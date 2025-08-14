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
	int plotid=Integer.parseInt(request.getParameter("plotid"));
  String comments=request.getParameter("comments");
  int rating=Integer.parseInt(request.getParameter("rating"));
  
  PreparedStatement ps=con.prepareStatement("insert into viewreview (plotid,customer,vendor,comments,rating)value(?,?,?,?,?)");
  ps.setInt(1,plotid);
  ps.setString(2,cemail);
  ps.setString(3,email);
  ps.setString(4,comments);
  ps.setInt(5,rating);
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