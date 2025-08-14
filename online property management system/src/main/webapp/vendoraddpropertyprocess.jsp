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
String rtempfile=File.createTempFile("temp","1").getParent();
       ArrayList<FileInputStream> listimg=new ArrayList<>();
 
	MultipartRequest multi= new MultipartRequest(request,rtempfile, 15*1024*1024);
	Enumeration files=multi.getFileNames();

	String email=multi.getParameter("email");
	String title=multi.getParameter("title");
	String registrationno=multi.getParameter("registrationno");
    long mobileno=Long.parseLong(multi.getParameter("mobileno"));
	String customer=multi.getParameter("customer");
	String layout=multi.getParameter("layout");
    long onesquarefeet=Long.parseLong(multi.getParameter("onesquarefeet"));
    long onesquarefeetcost=Long.parseLong(multi.getParameter("onesquarefeetcost"));
    long totalsquarefeets=Long.parseLong(multi.getParameter("totalsquarefeets"));
    long totalplotcost=Long.parseLong(multi.getParameter("totalplotcost"));
	String verification=multi.getParameter("verification");
	String address=multi.getParameter("address");
	String city=multi.getParameter("city");
	String location=multi.getParameter("location");
	String nearbylandmark=multi.getParameter("nearbylandmark");
	String negotiation=multi.getParameter("negotiation");
	String owner=multi.getParameter("owner");
	String legalstatus=multi.getParameter("legalstatus");
	String faceside=multi.getParameter("faceside");
	String loanavailable=multi.getParameter("loanavailable");
	String plottype=multi.getParameter("plottype");
    long leasecostperyear=Long.parseLong(multi.getParameter("leasecostperyear"));
	String plot=multi.getParameter("plot");
	String[] facilities=multi.getParameterValues("facilitiesavailable");
	
	String facilitiesList = String.join(",", facilities);
	String plottag=multi.getParameter("plottag");

	
	
	PreparedStatement ps=con.prepareStatement("insert into properties(email,title,registrationno,mobileno,customer,layout,onesquarefeet,onesquarefeetcost,totalsquarefeets,totalplotcost,verification,address,city,location,nearbylandmark,negotiation,owner,legalstatus,faceside,loanavailable,plot,plottype,facilitiesavailable,plottag,propertyimgFiletype,propertyimgContent,docFiletype,docContent,leasecostperyear) value(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)");
	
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
			fileExtesion.equalsIgnoreCase(".doc")||
			fileExtesion.equalsIgnoreCase(".pdf")||
		    fileExtesion.equalsIgnoreCase(".png");
			
	
	if(ff!=null && fileAllowed){
		fin=new FileInputStream(ff);
		listimg.add(fin);
	}
	else
	{
		out.println("please provide correct file");
	}
	}//end of the while loop
		
		try{
			
		
			ps.setString(1,email);
			ps.setString(2, title);
			ps.setString(3,registrationno );
			ps.setLong(4,mobileno);
			ps.setString(5,customer);
			ps.setString(6,layout);
			ps.setLong(7,onesquarefeet);
            ps.setLong(8,onesquarefeetcost);			
			ps.setLong(9,totalsquarefeets);
			ps.setLong(10,totalplotcost);
            ps.setString(11,verification);	
            ps.setString(12,address);
			ps.setString(13,city);
			ps.setString(14,location);
            ps.setString(15,nearbylandmark);			
			ps.setString(16,negotiation);
			ps.setString(17,owner);
            ps.setString(18,legalstatus);				
			ps.setString(19,faceside);
			ps.setString(20,loanavailable);
            ps.setString(21,plot);
            ps.setString(22,plottype);
            ps.setString(23,facilitiesList);
            ps.setString(24,plottag);
			ps.setLong(29,leasecostperyear);
			ps.setString(25,fileExtesion);
			ps.setString(27,fileExtesion);
			ps.setBinaryStream(26,(InputStream)listimg.get(0),(int)(ff.length()));
			ps.setBinaryStream(28,(InputStream)listimg.get(1),(int)(ff.length()));
			int n=ps.executeUpdate();
			if(n>0){
				session.setAttribute("email", email);
				%> 
				<script>alter("Property Added Successfully ") </script>
				<jsp:include page="vendorhome.jsp"/>
				<%
			}
		else
		{
			%><jsp:include page="vendorlogin.jsp"/><% 
		}
		
	}
	catch(Exception e)
	{
		e.printStackTrace();
	}


   

%>

</body>
</html>