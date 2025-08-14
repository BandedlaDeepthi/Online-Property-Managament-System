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

   
   <section class="blog_area area-padding">
    <div class="container">
      <div class="row">
        <div class="col-lg-12 ">
          <div class="row ">
     
   
   <%  
       int id=Integer.parseInt(request.getParameter("id"));
   try{
		PreparedStatement ps=con.prepareStatement("select * from properties where pid=?");
		ps.setInt(1,id);
		
		rs=ps.executeQuery();
		while(rs.next())
		{
%>
 <div class="col-lg-12 ">
 <article class="blog_item">
 <div class="blog_details " style="background-color:#ADD8E6;">
		 <div class="blog_item_img">
                <img class="card-img rounded-0" src="customerviewallpropertydisplay.jsp?temp=<%=rs.getInt(1)%>">
                
              </div> 

              
                <a class="d-inline-block" >
              
                <h5>Plot ID:<span><%=rs.getInt(1)%></span></h5>
                
                <h5 >Email Address:<span><%=rs.getString(2)%></span></h5>

                <h5 >Plot Title:<span><%=rs.getString(3)%></span></h5>

                <h5 >Plot Registration No:<span><%=rs.getString(4)%></span></h5>
                
               <h5 >Mobile No:<span><%=rs.getLong(5)%></span></h5>
                                   
                  <h5>Layout:<span><%=rs.getString(7)%></span></h5>
                 
                  <h5>No.of Square Feets:<span><%=rs.getInt(8)%></span></h5>

                   <h5>No.of Square Feets Cost:<span><%=rs.getInt(9)%></span></h5>
                  
                  <h5>Total no.of Square Feets:<span><%=rs.getInt(10)%></span></h5>
                  
                  <h5>Plot Total cost:<span><%=rs.getInt(11)%></span></h5>
                   
                  <h5>Verification:<span><%=rs.getString(12)%></span></h5>
                  
                 <h5>Address:<span><%=rs.getString(13)%></span></h5>
                  
                 <h5>City:<span><%=rs.getString(14)%></span></h5>
                 
                 <h5>Location:<span><%=rs.getString(15)%></span></h5>
                 
                 <h5>Near by Landmark:<span><%=rs.getString(16)%></span></h5>
                   
                   <h5>Negotiation:<span><%=rs.getString(17)%></span></h5>
                   
                   <h5>Plot Type:<span><%=rs.getString(23)%></span></h5>
                   
                   <h5>Loan Available:<span><%=rs.getString(21)%></span></h5>
                   
                   <h5>Plot Tag:<span><%=rs.getString(25)%></span></h5>
                   
                   <h5>Facilities Available:<span><%=rs.getString(24)%></span></h5>
                  
                   <br>
                   <div>
                  <a class="btn btn-info" href="viewreview.jsp?email=<%=rs.getString(2)%>&plotid=<%=rs.getInt(1)%>">Reviews</a>
                   
                  </div> 
                </a>
                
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