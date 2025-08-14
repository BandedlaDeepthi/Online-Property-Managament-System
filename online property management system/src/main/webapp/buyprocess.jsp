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
	String email=request.getParameter("email");
 	String cemail=request.getParameter("cemail");
	int plotid=Integer.parseInt(request.getParameter("plotid"));
	long totalplotcost=Long.parseLong(request.getParameter("plottotalcost"));
    
    try{
		
		PreparedStatement ps=con.prepareStatement("insert into buy(plotid,email,customeremail,plotcost) values(?,?,?,?)");
		ps.setInt(1,plotid);
		ps.setString(2,email);
		ps.setString(3,cemail);
		ps.setLong(4,totalplotcost);
	    int n=ps.executeUpdate();
	    
	    if(n==1){
	   	 
	   	 %>
	   	 <script>alert("Data Sent Successfully.")</script>
	   	 <jsp:include page="customerviewallproperty.jsp"></jsp:include>
	   	 <% 
	    }else{
	   	 %>
	   	 	   	 <script>alert("Failed to Send Data.")</script>
	   	 <jsp:include page="buy.jsp"></jsp:include>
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