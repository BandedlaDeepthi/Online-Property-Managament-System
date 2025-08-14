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
   
   String email=(String)session.getAttribute("email");
   String rtempfile=File.createTempFile("temp","1").getParent();

	MultipartRequest multi= new MultipartRequest(request,rtempfile, 15*1024*1024);
	Enumeration files=multi.getFileNames();
     
	PreparedStatement ps=con.prepareStatement("update vendor set filetype=?,content=? where email=?");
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
						
			ps.setString(1,fileExtesion);
			ps.setBinaryStream(2,(InputStream)fin,(int)(ff.length()));
			ps.setString(3,email);
			
			int n=ps.executeUpdate();
			if(n>0){
				%> 
				<script>alter(" Successfully Updated") </script>
				<jsp:include page="vendorprofileupdate.jsp"/>
				<%
			}
		else
		{	
			%>
			<script>alter("Failed to Update")</script>
			<jsp:include page="vendorprofileupdate.jsp"/>
			<% 
		}
		
	}
		catch(Exception e)
		{
			e.printStackTrace();
		}
	}
	}
	

    %>

</body>
</html>