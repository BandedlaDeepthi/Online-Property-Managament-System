<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"  import ="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
	String email=request.getParameter("email");
	String oldpassword=request.getParameter("oldpassword");
	String newpassword=request.getParameter("newpassword");
	
	try{
		Connection con=null;
		
		ResultSet rs=null;

		Class.forName("com.mysql.jdbc.Driver");  
		con=DriverManager.getConnection("jdbc:mysql://localhost:3307/dreamers","root","root");
		
		PreparedStatement ps=con.prepareStatement("select * from admin_data where email=? and pass=?");
	   ps.setString(1,email);
	   ps.setString(2,newpassword);
	   rs=ps.executeQuery();
	   int rows=0;
	   while(rs.next())
	   {
		 rows++;  
	   }
	  if(rows>0)
	  {   
		  %>
		  <script>alert("Password already exsit.Please enter new password")</script>
		  <jsp:include page="adminchangepassword.jsp"></jsp:include>
		  <%
	  }
	  if(rows==0)
	  {
		  
		  PreparedStatement ps2=con.prepareStatement("Update admin_data set pass=? where email=? and pass=?"); 
		  ps2.setString(1,newpassword);
		  ps2.setString(2,email);
		  ps2.setString(3,oldpassword);
		  int row=0;
		  row=ps2.executeUpdate();
		  if(row>0)
		  {
		  %>
		  <script>alert("Password Updated Successfully")</script>
		  <jsp:include page="admin.jsp"/>
		  <%
		  }
		  else
		  {
			  %>
			  <script>alert("Failed to Update Password")</script>
			  <jsp:include page="adminchangepassword.jsp"/>
			  <%
			    
		  }
	  }
	  
	}
	catch(Exception e)
	{
		e.printStackTrace();
	}
%>
</body>
</html>