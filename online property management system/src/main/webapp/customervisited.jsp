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

<section class="breadcrumb blog_bg17">
      <div class="container">
         <div class="row">
            <div class="col-lg-12">
               <div class="breadcrumb_iner">
                  <div class="breadcrumb_iner_item">
                     <h2 style="text-shadow : 2px 2px black;">Customer Visited</h2>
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
		PreparedStatement ps=con.prepareStatement("select * from visitsite where selleremail=?");
		ps.setString(1,email);
		rs=ps.executeQuery();
		while(rs.next())
		{
%>
 <div class="col-lg-5 ">
 <article class="blog_item">
 <div class="blog_details " style="background-color:#ADD8E6;">
		 

              
                <a class="d-inline-block" >  
                <h5>Email :<span><%=rs.getString(5)%></span></h5>                
                 <h5>address:<span><%=rs.getString(4)%></span></h5> 
                 <h5>Mobile No:<span><%=rs.getString(6)%></span></h5> 
                 <h5>Date:<span><%=rs.getString(7)%></span></h5> 
                  <h5>Time:<span><%=rs.getString(8)%></span></h5> 
                  <h5>Description:<span><%=rs.getString(9)%></span></h5> 
                                 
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