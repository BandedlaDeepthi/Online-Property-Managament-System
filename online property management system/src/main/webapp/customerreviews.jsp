<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import ="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<%@ include file="headlink.jsp" %>
</head>
<body>
<%@ include file="customerheader.jsp" %>
<section class="breadcrumb blog_bg30">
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
		<th>Email</th>
		<th>Comments</th>
		<th>Rating</th>
		<th>Date and Time</th>
		
		

</tr>
</thead>

<%@ include file="connect.jsp"%>
<%
	String email=(String)session.getAttribute("email");
    int plotid=Integer.parseInt(request.getParameter("id"));
try{
	
	
	PreparedStatement ps=con.prepareStatement("select * from viewreview where vendor=? and plotid=?");
	ps.setString(1,email);
	ps.setInt(2,plotid);
    rs=ps.executeQuery();
    int count=0;
    while(rs.next()){
    	%>
    	<tr>
    		<td><%=rs.getInt(1) %></td>
	    	<td><%=rs.getString(5)%></td>
	    	<td><%=rs.getString(6) %></td>
	    	<td><%=rs.getString(7) %></td>
	    	<td><%=rs.getString(3) %></td>
	    	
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

    	</section>
         

   <%@ include file="footer.jsp" %>
<%@ include file="script.jsp" %>
      
</body>
</html>
</body>
</html>