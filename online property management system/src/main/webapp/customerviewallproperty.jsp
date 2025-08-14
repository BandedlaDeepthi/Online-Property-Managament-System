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
<section class="breadcrumb blog_bg23">
      <div class="container">
         <div class="row">
            <div class="col-lg-12">
               <div class="breadcrumb_iner">
                  <div class="breadcrumb_iner_item">
                     <h2 style="text-shadow : 2px 2px black;">View All Property</h2>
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
       String email=(String)session.getAttribute("email"); 
   try{
		PreparedStatement ps=con.prepareStatement("select * from properties where email!=?");
		ps.setString(1,email);
		
		rs=ps.executeQuery();
		while(rs.next())
		{
%>
 <div class="col-lg-5 ">
 <article class="blog_item">
 <div class="blog_details " style="background-color:#ADD8E6;">
		 <div class="blog_item_img">
                <img class="card-img rounded-0" style="height:50vh;width:100vh;"src="customerviewallpropertydisplay.jsp?temp=<%=rs.getInt(1)%>">
                
              </div> 

              
                <div class="d-inline-block mt-2" >
                
               <h5 >Seller Type:<span><%=rs.getString(3)%></span></h5>
                  
                 <h5>Plot ID:<span><%=rs.getInt(1)%></span></h5>
                 
                  <h5>Plot for:<span><%=rs.getString(22)%></span></h5>
                 
                  <h5>Plot Owner:<span><%=rs.getString(18)%></span></h5>

                   <h5>Email:<span><%=rs.getString(2)%></span></h5>
                  
                  <h5>Plot Measure(sq.yards):<span><%=rs.getString(10)%></span></h5>
                  
                  <h5>Plot Total cost:<span><%=rs.getInt(11)%></span></h5>
                   <div>
                   <%
                   String status=rs.getString(30);
                   String leased="leased";
                   String buyed="buyed";
                   if(status.equalsIgnoreCase(leased))
       	    	{
       	    		%>
       	    		<a class="btn btn-success">Leased</a>
       	    		<%
       	    	}else if(status.equalsIgnoreCase(buyed))
       	    		{
       	    		%>
       	    		<a class="btn btn-primary">Buyed</a>
       	    		<%
       	    		}
       	    		else
       	    		{
                   %>
                   <div>
                  <a class="btn btn-info" href="visitsite.jsp?pid=<%=rs.getLong(1)%>&email=<%=rs.getString(2)%>"> visit Site</a>
                  <a class="btn btn-success" href="lease.jsp?leasecost=<%=rs.getLong(31)%>&plotid=<%=rs.getInt(1)%>&email=<%=rs.getString(2)%>"> Lease</a>
                  <a class="btn btn-primary" href="buy.jsp?totalplotcost=<%=rs.getLong(11)%>&plotid=<%=rs.getInt(1)%>&email=<%=rs.getString(2)%>">  Buy</a>
                  <a class="btn btn-warning" href="allpropertyviewmore.jsp?id=<%=rs.getInt(1)%>"> View More</a>
                  </div>
                  <%
                  
       	    		}
                  %>
                   
                    </div> 
                </div>
                
                <ul class="blog-info-link">
                </ul>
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