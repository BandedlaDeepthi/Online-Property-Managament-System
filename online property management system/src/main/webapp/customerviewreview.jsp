<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import ="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<%@ include file="headlink.jsp" %>
</head>
<body>
<%@ include file="customerheader.jsp" %>
<section class="breadcrumb blog_bg13">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="breadcrumb_iner">
                        <div class="breadcrumb_iner_item">
                            <h2 style="text-shadow : 2px 2px black;"> View Reviews </h2>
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
		<th>Customer</th>
		<th>Comments</th>
		<th>rating</th>
		<th>Date and Time</th>
		
		

</tr>
</thead>

<%@ include file="connect.jsp"%>
<%
	String email=request.getParameter("email");

try{
	
	
	PreparedStatement ps=con.prepareStatement("select * from vendorviewreview where vendor=?");
	ps.setString(1,email);
    rs=ps.executeQuery();
    int count=0;
    while(rs.next()){
    	%>
    	<tr>
    		<td><%=rs.getInt(1) %></td>
	    	<td><%=rs.getString(3)%></td>
	    	<td><%=rs.getString(5) %></td>
	    	<td><%=rs.getInt(6)%></td>
	    	<td><%=rs.getString(2) %></td>
	    	
	    <tr>
	    <%
	    count++;
	    }
    if(count==0)
    { %>
         <tr>
    		<th colspan=11>no data found</th>
    	</tr>
    	<%
    	
    }
	    }
catch(Exception e)
{
	e.printStackTrace();
}
%>
</tbody>
</table>
        <a class="btn btn-warning" href="customerviewvendorviewreviews.jsp?email=<%=email%>">+ Add Review</a>

    	</section>
         

   <%@ include file="footer.jsp" %>
<%@ include file="script.jsp" %>
      
</body>
</html>
</body>
</html>