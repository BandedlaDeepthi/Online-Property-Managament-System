<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import ="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<%@include file="headlink.jsp" %>
</head>
<body>
<%@include file="vendorheader.jsp" %>
	<section class="breadcrumb blog_bg40">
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
		<th>Image</th>
		<th> Action</th>
		
		

</tr>
</thead>
<tbody>
<%@ include file="connect.jsp"%>
<%

try{
	String email=(String)session.getAttribute("email");
	

	PreparedStatement ps=con.prepareStatement("select * from vendor where email=?");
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
	    	<td><img src="vendordisplay.jsp?temp=<%=rs.getString(5)%>" alt="vendor Photo" style="width:100px;height:100px;"/></td>
	    	<td><a href="vendordelete.jsp?email=<%=rs.getString(5)%>" class="btn btn-danger mb-2" onclick="return confirm('Do you want to delete details?')">Delete</a><br><a href="vendorupdate.jsp?email=<%=rs.getString(5) %>" class="btn btn-success" onclick="return confirm('Do you want to update details?')">update</a></td>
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