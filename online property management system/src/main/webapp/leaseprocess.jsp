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
	long costperyear=Long.parseLong(request.getParameter("leasecostperyear"));
	String leasefor=request.getParameter("leasefor");
    long years=Long.parseLong(request.getParameter("noofyears"));
    long totalplotcost=Long.parseLong(request.getParameter("totalleasecost"));
    
    try{
		
		PreparedStatement ps=con.prepareStatement("insert into lease(plotid,email,customeremail,costperyear,leasefor,noofyears,totalleasecost) values(?,?,?,?,?,?,?)");
		ps.setInt(1,plotid);
		ps.setString(2,email);
		ps.setString(3,cemail);
		ps.setLong(4,costperyear);
		ps.setString(5,leasefor);
        ps.setLong(6,years);			
		ps.setLong(7,totalplotcost);
	    int n=ps.executeUpdate();
	    
	    if(n==1){
	   	 
	   	 %>
	   	 <script>alert("Data Sent Successfully")</script>
	   	 <jsp:include page="customerviewallproperty.jsp"></jsp:include>
	   	 <% 
	    }else{
	   	 %>
	   	 	   	 <script>alert("Data Failed to Sent")</script>
	   	 <jsp:include page="lease.jsp"></jsp:include>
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