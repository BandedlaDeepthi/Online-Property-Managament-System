<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<%@ include file="headlink.jsp" %>
</head>
<body>
<%@ include file="customerheader.jsp" %>
<%@ include file="connect.jsp" %>
<section class="breadcrumb blog_bg28">
      <div class="container">
         <div class="row">
            <div class="col-lg-12">
               <div class="breadcrumb_iner">
                  <div class="breadcrumb_iner_item">
                     <h2 style="text-shadow : 2px 2px black;">Leased</h2>
                  </div>
               </div>
            </div>
         </div>
      </div>
   </section>
   
   
   <section class="blog_area area-padding">
    <div class="container">
      <div class="row">
        <div class="col-lg-12 ">
          <div class="row ">
     
   
   <%  
     int pid=Integer.parseInt(request.getParameter("id"));
     String email=request.getParameter("email");
   
   try{

 	PreparedStatement ps=con.prepareStatement("select * from lease where email=? and plotid=?");
	ps.setString(1,email);
	ps.setInt(2,pid);
		rs=ps.executeQuery();
		int count=0;
		while(rs.next())
		{ count++;
%>
 <div class="col-lg-5 ">
 <article class="blog_item">
 <div class="blog_details " style="background-color:#ADD8E6;">

              
                    <h5>Plot ID:<span><%=rs.getInt(2)%></span></h5>
                 
                
               		<h5>Email:<span><%=rs.getString(4)%></span></h5>
                  
                 	<h5>cost per Year:<span><%=rs.getString(5)%></span></h5>
                 
                 	 <h5>Lease For :<span><%=rs.getString(6)%></span></h5>
                 
                 	 <h5>No.of Years :<span><%=rs.getLong(7)%></span></h5>

                 	  <h5>Total Lease Cost:<span><%=rs.getString(8)%></span></h5>
                  
                  <div>
                 <%
	    	String status=rs.getString(9);
	    	String accept="accepted";
	    	String reject="rejected";
	    	if(status.equalsIgnoreCase(accept))
	    	{
	    		%>
	    		<a class="btn btn-info">Accepted</a>
	    		<%
	    	}else if(status.equalsIgnoreCase(reject))
	    		{
	    		%>
	    		<a class="btn btn-danger">Rejected</a>
	    		<%
	    		}
	    		else
	    		{
	    			%>
      	    		<a class="btn btn-info" href="viewleasedaccept.jsp?email=<%=rs.getString(3)%>&id=<%=rs.getInt(2)%>">Accept</a>
                    <a class="btn btn-info" href="viewleasedreject.jsp?email=<%=rs.getString(3)%>&id=<%=rs.getInt(2)%>">Reject</a>
                    <%
	    		}
		
	    	%>
  
                   </div>
               
                
                <ul class="blog-info-link">
                </ul>
              </div>
             
            </article>
            </div>
		<%
		}
		if(count==0)
		{
			%>
			<div class="col-lg-5 ">
 <article class="blog_item">
 <div class="blog_details " style="background-color:#ADD8E6;"> 
			<h5 class="ml-4" >No Data Found</h5>
			</div>
			</article>
			</div>
						<%
			
		
		}
   }
   catch(Exception e)
   {
	   e.printStackTrace();
   }
		
		
		%>
		


		</div>
		</div>
		</div>
		</div>
		</section>
		<%@ include file="footer.jsp" %>
<%@ include file="script.jsp" %>

</body>
</html>