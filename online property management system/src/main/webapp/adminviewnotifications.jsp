<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<%@ include file="headlink.jsp" %>
</head>
<body>
<%@ include file="adminheader.jsp" %>

<section class="breadcrumb blog_bg12">
<div class="container">
    <div class="row">
        <div class="col-lg-12">
            <div class="breadcrumb_iner">
                <div class="breadcrumb_iner_item">
                    <h2 style="text-shadow : 2px 2px black;"> View notifications</h2>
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
         <th>S.No</th>
		<th>Title</th>
		<th>Description</th>
		<th>Date and Time</th>
		<th>Action</th>
		
		
</tr>

</thead>
<tbody>
<%@include file="connect.jsp"%>
<% 
try{
	
	

	PreparedStatement ps=con.prepareStatement("select * from adminaddnotifications");
    rs=ps.executeQuery();
    int count=0;
    while(rs.next()){
    	%>
    	<tr>
    	    <td><%=rs.getInt(1) %></td>
    		<td><%=rs.getString(3) %></td>
    		<td><%=rs.getString(4) %></td>
	    	<td><%=rs.getString(2)%></td>
	    	<td> <a class="btn btn-danger red" href="adminaddnotificationdelete.jsp?id=<%=rs.getInt(1)%>" onclick="return confirm('Do you want to Delete?')">Delete</a></td>
	    	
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




%>
</body>
</html>