<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*,java.sql.Date,com.oreilly.servlet.*,java.util.*,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%@ include file="connect.jsp" %>
<%

String rtempfile=File.createTempFile("temp","1").getParent();

MultipartRequest multi= new MultipartRequest(request,rtempfile, 15*1024*1024);
Enumeration files=multi.getFileNames();

String fullname=multi.getParameter("fullname");
long phoneno=Long.parseLong(multi.getParameter("phoneno"));
String DOB=multi.getParameter("DOB");
Date date=Date.valueOf(DOB);
String email=multi.getParameter("email");
String password=multi.getParameter("password");
String address=multi.getParameter("address");
String city=multi.getParameter("city");
long pincode=Long.parseLong(multi.getParameter("pincode"));
	
try{
	
	Class.forName("com.mysql.jdbc.Driver");  
    con=DriverManager.getConnection("jdbc:mysql://localhost:3307/dreamers","root","root");
     PreparedStatement ps=con.prepareStatement("update property set fullname=?,phoneno=?,DOB=?,address=?,city=?,pincode=?,filetype=?,content=? where email=?");
	
     String name="";
 	String fileExtesion="";
 	File ff=null;
 	FileInputStream fin=null;
 	
 	while(files.hasMoreElements())
 	{
 	name=(String)files.nextElement();
 	ff=multi.getFile(name);
 	fileExtesion=ff.getName().substring(ff.getName().lastIndexOf("."));
 	
 	boolean fileAllowed=fileExtesion.equalsIgnoreCase(".jpeg")||
 			fileExtesion.equalsIgnoreCase(".jpg")||
 		    fileExtesion.equalsIgnoreCase(".png");
 			
 	
 	if(ff!=null && fileAllowed){
 		try{
 			
 			fin=new FileInputStream(ff);
 			fin=new FileInputStream(ff);
			ps.setString(1,fullname);
			ps.setLong(2,phoneno);
			ps.setDate(3,date);
			
			ps.setString(4,address);
			ps.setString(5,city);
            ps.setLong(6,pincode);			
			ps.setString(7,fileExtesion);
			ps.setBinaryStream(8,(InputStream)fin,(int)(ff.length()));
			ps.setString(9,email);
			int n=ps.executeUpdate();
			if(n>0){
				session.setAttribute("email", email);
				%> 
				<script>alter("Data Updated") </script>
				<jsp:include page="customerviewprofile.jsp"/>
				<%
			}
		else
		{
			%>
			<script>alter(" Data not Updated") </script>
			<jsp:include page="customerviewprofile.jsp"/><% 
		}
		
	}
	catch(Exception e)
	{
		e.printStackTrace();
	}
}
else
{
	out.println("please provide correct file");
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