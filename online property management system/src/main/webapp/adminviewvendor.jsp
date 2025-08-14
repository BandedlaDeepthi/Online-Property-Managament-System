<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import ="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<%@include file="headlink.jsp" %>
</head>
<body>
	<%@ include file="adminheader.jsp" %>
   
   <section class="breadcrumb blog_bg10">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="breadcrumb_iner">
                        <div class="breadcrumb_iner_item">
                            <h2 style="text-shadow : 2px 2px black;"> View Vendors</h2>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    
 <!-- <div class="col-lg-5 ">
 <article class="blog_item">
 <div class="blog_details " style="background-color:#ADD8E6;">
		 <a class="d-inline-block" > -->

  <section class="m-5"> 
  
    	<table  class=" table table-responsive table-bordered border-2 ">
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
		<th> Status</th>
		<th> Action</th>
</tr>
</thead>
<tbody>
<%@ include file="connect.jsp" %>
<%

try{
	
	
	PreparedStatement ps=con.prepareStatement("select * from vendor");
    rs=ps.executeQuery();
    int count=0;
    while(rs.next()){
    	%>
    	<tr>
    	    <td><%=rs.getString(1)%></td>
    		<td><%=rs.getString(2) %></td>
	    	<td><%=rs.getLong(3)%></td>
	    	<td><%=rs.getDate(4) %></td>
	    	<td><%=rs.getString(5)%></td>
	    	<td><%=rs.getString(7) %></td>
	    	<td><%=rs.getString(8) %></td>
	    	<td><%=rs.getLong(9)%></td>
	    	<td><img src="vendordisplay.jsp?temp=<%=rs.getString(5)%>" alt="vendor Photo" style="width:100px;height:100px;"/></td>
	    	<td><%=rs.getString(12) %></td>
	    	<%
	    	String status=rs.getString(12);
	    	String accept="accepted";
	    	String reject="rejected";
	    	if(status.equals (accept))
	    	{
	    		%>
	    		<td><a class="btn btn-danger" href="admindeletevendor.jsp?email=<%=rs.getString(5)%>" onclick="return confirm('Do you want to Delete?')">Delete</a></td>
	    		<%
	    	}
	    		else if(status.equals(reject))
	    		{
	    		%>
	    		<td><a  class="btn btn-danger" href="admindeletevendor.jsp?email=<%=rs.getString(5)%>" onclick="return confirm('Do you want to Delete?')">Delete</a></td>
	    		<%
	    		}
	    		else
	    		{
	    		%>
	    	<td><a class="btn btn-success mb-2" href="adminacceptvendor.jsp?email=<%=rs.getString(5)%>" onclick="return confirm('Do you want to Accept Vendor?')">Accept</a>&nbsp;<a class="btn btn-danger" href="adminrejectvendor.jsp?email=<%=rs.getString(5) %>" onclick="return confirm('want to Reject Vendor Request')">Reject</a></td>
    	</tr>
    	<%
    	}
    	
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
<%@ include file="script.jsp" %>
      
</body>
</html>