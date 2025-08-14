<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.* ,java.sql.Date ,com.oreilly.servlet.*,java.util.*,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%	
	Connection con=null;
	ResultSet rs=null;
ArrayList<FileInputStream> lisimg=new ArrayList<>();
	Class.forName("com.mysql.jdbc.Driver");  
	con=DriverManager.getConnection("jdbc:mysql://localhost:3307/dreamers","root","root");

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
    
    PreparedStatement ps1=con.prepareStatement("select * from property where email=? ");
    ps1.setString(1,email);
    rs=ps1.executeQuery();
    int rows=0;
    while(rs.next())
    {
    	rows++;
    }
    if(rows==0)
    {
	PreparedStatement ps=con.prepareStatement("insert into property(fullname,phoneno,DOB,email,pass,address,city,pincode, filetype,content) value(?,?,?,?,?,?,?,?,?,?)");
	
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
		fin=new FileInputStream(ff);
		lisimg.add(fin);
	}
	else
	{
		out.println("please provide correct file");
	}
	}//end of the while loop
		
		try{
			
		
			ps.setString(1,fullname);
			ps.setLong(2,phoneno);
			ps.setDate(3,date);
			ps.setString(4,email);
			ps.setString(5,password);
			ps.setString(6,address);
			ps.setString(7,city);
            ps.setLong(8,pincode);			
			ps.setString(9,fileExtesion);
			ps.setBinaryStream(10,(InputStream)lisimg.get(0),(int)(ff.length()));
			
			int n=ps.executeUpdate();
			if(n>0){
				session.setAttribute("email", email);
				%> 
				<script>alter(" Successfully Registered") </script>
				<jsp:include page="customerhome.jsp"/>
				<%
			}
		else
		{
			%><jsp:include page="customer.jsp"/><% 
		}
		
	}
	catch(Exception e)
	{
		e.printStackTrace();
	}

    }
    else
    {
    	%>
    	<script>alert("You are already Registered")  </script>
    	<jsp:include page="customer.jsp"/><% 
    	
    }
%>
</body>
</html>