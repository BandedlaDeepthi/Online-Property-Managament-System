<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.* ,java.sql.Date ,com.oreilly.servlet.*,java.util.*,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<%@include file="headlink.jsp" %>
</head>
<body>
	<body>
<%@include file="customerheader.jsp" %>
	<section class="breadcrumb blog_bg27">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="breadcrumb_iner">
                        <div class="breadcrumb_iner_item">
                            <h2 style="text-shadow : 2px 2px black;"> View Profile </h2>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <section class="m-5">
    	<table  class=" table table-bordered ">
<thead>
<tr> 
		<th>Full Name</th>
		<th>Phone No</th>
		<th>DOB</th>
		<th>Email</th>
		<th>Address</th>
		<th>City</th>
		<th>Pincode</th>
		<th>image</th>
		<th> Action</th>
		
		

</tr>
</thead>
<tbody>
<%

try{
	String email=(String)session.getAttribute("email");
	Connection con=null;

	ResultSet rs=null;
	Class.forName("com.mysql.jdbc.Driver");  
	con=DriverManager.getConnection("jdbc:mysql://localhost:3307/dreamers","root","root");

	PreparedStatement ps=con.prepareStatement("select * from property where email=?");
	ps.setString(1,email);
    rs=ps.executeQuery();
    int count=0;
    while(rs.next()){
    	%>
    	<tr>
    		<td><%=rs.getString(2) %></td>
	    	<td><%=rs.getLong(3)%></td>
	    	<td><%=rs.getDate(4) %></td>
	    	<td><%=rs.getString(5)%></td>
	    	<td><%=rs.getString(7) %></td>
	    	<td><%=rs.getString(8) %></td>
	    	<td><%=rs.getLong(9)%></td>
	    	<td><img src="customerdisplay.jsp?temp=<%=rs.getString(5)%>" alt="customer Photo" style="width:100px;height:100px;"/></td>
	    	<td><a href="customerdelete.jsp?email=<%=rs.getString(5)%>" class="btn btn-danger mb-2" onclick="return confirm(' You Want to Delete Details?')">delete</a><br><a href="customerupdate.jsp?email=<%=rs.getString(5) %>" class="btn btn-success" onclick="return confirm('You want to Update Details')">update</a></td>
    	</tr>
    	
    	<% 
    	count++;
    }
    if(count==0){
    	%>
    	
    	<tr>
    		<th colspan=11>no data found</th>
    	</tr>
    	<%
    }

}   
catch(Exception e){
	e.printStackTrace();
}
%>

</tbody>
</table>
 </section>
<%@ include file="footer.jsp" %>
<%@ include file="script.jsp" %>
</body>
</html>