<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<%@ include file="headlink.jsp" %>
</head>
<body>
<%@ include file="adminheader.jsp" %>

<section class="breadcrumb blog_bg2">
<div class="container">
    <div class="row">
        <div class="col-lg-12">
            <div class="breadcrumb_iner">
                <div class="breadcrumb_iner_item">
                    <h2 style="text-shadow : 2px 2px black;"> View Contact</h2>
                </div>
            </div>
        </div>
    </div>
</div>
</section>

<section class="m-5" >
    	<table  class=" table table-bordered ">
<thead>
<tr> 
		<th>S.No</th>
		<th>Full Name</th>
		<th>Email</th>
		<th>Subject</th>
		<th>Message</th>
</tr>

</thead>
<tbody>
<%@include file="connect.jsp"%>
<% 
try{
	
	

	PreparedStatement ps=con.prepareStatement("select * from contact");
    rs=ps.executeQuery();
    int count=0;
    while(rs.next()){
    	%>
    	<tr>
    		<td><%=rs.getString(1) %></td>
    		<td><%=rs.getString(2) %></td>
	    	<td><%=rs.getString(3)%></td>
	    	<td><%=rs.getString(4) %></td>
	    	<td><%=rs.getString(5)%></td>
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