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
<section class="breadcrumb blog_bg22">
      <div class="container">
         <div class="row">
            <div class="col-lg-12">
               <div class="breadcrumb_iner">
                  <div class="breadcrumb_iner_item">
                     <h2 style="text-shadow : 2px 2px black;">View Vendor</h2>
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
   
  
   try{
		PreparedStatement ps=con.prepareStatement("select * from vendor");
		
		rs=ps.executeQuery();
		while(rs.next())
		{
%>
 <div class="col-lg-4 mb-4">
 <article class="blog_item">
		 <div class="blog_item_img">
                <img class="card-img rounded-0" style="height:60vh;width:100%;" src="vendordisplay.jsp?temp=<%=rs.getString(5)%>">
                
              </div> 

              <div class="blog_details">
                <a class="d-inline-block" >
                  <h4><%=rs.getString(2)%></h4>
                  <h5><%=rs.getString(3)%></h5>
                  <h4><%=rs.getString(5)%></h4>
                  <h4><%=rs.getString(7)%></h4>
                  <h4><%=rs.getString(8)%></h4>
                </a>
                
                <ul class="blog-info-link">
                  <li><a href="customerviewreview.jsp?email=<%=rs.getString(5)%>"><i class="far fa-comments"></i>View Reviews</a></li>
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