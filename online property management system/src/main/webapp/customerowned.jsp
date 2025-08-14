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
<section class="breadcrumb blog_bg19">
      <div class="container">
         <div class="row">
            <div class="col-lg-12">
               <div class="breadcrumb_iner">
                  <div class="breadcrumb_iner_item">
                     <h2 style="text-shadow : 2px 2px black;">Owned</h2>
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
       String status="accepted";
   try{
		PreparedStatement ps=con.prepareStatement("select * from buy where customeremail=? and status=?");
		ps.setString(1,email);
		ps.setString(2,status);
		
		rs=ps.executeQuery();
		int count=0;
		while(rs.next())
		{
			count++;
%>
 <div class="col-lg-5 ">
 <article class="blog_item">
 <div class="blog_details " style="background-color:#ADD8E6;">
		

              
                <div class="d-inline-block" >
                
               
                  
                 <h5>Plot ID:<span><%=rs.getInt(2)%></span></h5>
                 
 				<h5>Email:<span><%=rs.getString(3)%></span></h5>  
 				               
                  <h5>Total Plot cost:<span><%=rs.getInt(5)%></span></h5>
                  
                  
                  </div>
                  </article>
                  </div>
                  <%
                  }
		if(count==0)
		{
		  %><h5>No Data Found</h5>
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