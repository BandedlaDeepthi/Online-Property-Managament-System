<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<%@ include file="headlink.jsp" %>
</head>
<body>
<%@ include file="vendorheader.jsp" %>
<%@ include file="connect.jsp" %>
<section class="breadcrumb blog_bg37">
      <div class="container">
         <div class="row">
            <div class="col-lg-12">
               <div class="breadcrumb_iner">
                  <div class="breadcrumb_iner_item">
                     <h2 style="text-shadow : 2px 2px black;">View Property</h2>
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
		PreparedStatement ps=con.prepareStatement("select * from properties where email=?");
		ps.setString(1,email);
		rs=ps.executeQuery();
		while(rs.next())
		{
%>
 <div class="col-lg-5 ">
 <article class="blog_item">
 <div class="blog_details shadow-lg " style="background-color:#ADD8E6;">
		 <div class="blog_item_img">
                <img class="card-img rounded-0 mb-3" src="customerviewallpropertydisplay.jsp?temp=<%=rs.getInt(1)%>">
                
              </div> 

              
                <a class="d-inline-block" >
                  
                 <h5>Plot ID:<span><%=rs.getInt(1)%></span></h5>
                 
                 <h5>Email:<span><%=rs.getString(2)%></span></h5>
                 
                  <h5>Name:<span><%=rs.getString(18)%></span></h5>
                 
                  <h5>Mobile No:<span><%=rs.getString(5)%></span></h5>
                                  
                  <h5>City:<span><%=rs.getString(14)%></span></h5>

                   <div>
                  <a class="btn btn-info" href="individualvendorreviews.jsp?id=<%=rs.getInt(1)%>"> Reviews</a>
                  <a class="btn btn-success" href="vendorvisitors.jsp?id=<%=rs.getInt(1)%>&email=<%=rs.getString(2)%>"> Visitors </a>
                   <a class="btn btn-success" href="viewleased.jsp?id=<%=rs.getInt(1)%>&email=<%=rs.getString(2)%>"> Leased </a>
                  <a class="btn btn-success" href="viewbuyers.jsp?id=<%=rs.getInt(1)%>&email=<%=rs.getString(2)%>"> Buyer </a>
                   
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