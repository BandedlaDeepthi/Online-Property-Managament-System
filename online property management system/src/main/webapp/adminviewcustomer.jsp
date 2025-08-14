<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import ="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<%@include file="headlink.jsp" %>
</head>
<body>
	<%@ include file="adminheader.jsp" %>
   <section class="breadcrumb blog_bg9">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="breadcrumb_iner">
                        <div class="breadcrumb_iner_item">
                            <h2 style="text-shadow : 2px 2px black;"> View Customers</h2>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
  <section class="m-5">
    	<table  class=" table table-responsive table-bordered border-2">
<thead>
<tr>     
        <th>S.No</th>
		<th>Full Name</th>
		<th>Phone No</th>
		<th>DOB</th>
		<th>Email</th>
		<th>Address</th>
		<th>City</th>
		<th>Pincode</th>
		<th>image</th>
		<th>status</th>
		<th> Actions</th>

</tr>
</thead>
<tbody>
<%@ include file="connect.jsp" %>
<%

try{
	

	PreparedStatement ps=con.prepareStatement("select * from property");
    rs=ps.executeQuery();
    int count=0;
    while(rs.next()){
    	%>
    	<tr>
    	     <td><%=rs.getString(1) %></td>
    		<td><%=rs.getString(2) %></td>
	    	<td><%=rs.getLong(3)%></td>
	    	<td><%=rs.getDate(4) %></td>
	    	<td><%=rs.getString(5)%></td>
	    	<td><%=rs.getString(7) %></td>
	    	<td><%=rs.getString(8) %></td>
	    	<td><%=rs.getLong(9)%></td>
	    	<td><img src="customerdisplay.jsp?temp=<%=rs.getString(5)%>" alt="customer Photo" style="width:100px;height:100px;"/></td>
	    	<td><%=rs.getString(12)%></td>
	    	<%
	    	String status=rs.getString(12);
	    	String accept="accepted";
	    	String reject="rejected";
	    	if(status.equals (accept))
	    	{
	    		%>
	    		<td><a class="btn btn-danger" href="admindeletecustomer.jsp?email=<%=rs.getString(5)%>" onclick="return confirm('Do you want to Delete?')"">Delete</a></td>
	    		<%
	    	}
	    		else if(status.equals(reject))
	    		{
	    		%>
	    		<td><a  class="btn btn-danger" href="admindeletecustomer.jsp?email=<%=rs.getString(5)%>" onclick="return confirm('Do you want to Delete?')">Delete</a></td>
	    		<%
	    		}
	    		else
	    		{
	    			%><td><a class="btn btn-success mb-2"  href="adminacceptcustomer.jsp?email=<%=rs.getString(5)%>" onclick="return confirm('Do you want to Accept Customer?')">Accept</a> <br> <a class="btn btn-danger" href="adminrejectcustomer.jsp?email=<%=rs.getString(5) %>" onclick="return confirm('want to Reject Customer Request')">Reject</a></td>
	    			<%	    		
	    		} %>
    	</tr>
    	
    	<% 
    	count++;
    }
    if(count==0){
    	%>
    	
    	<tr>
    		<td colspan="11">no data found</td>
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
<%@ include file="script.jsp" %>[]
      
</body>
</html>