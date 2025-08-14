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
<section class="breadcrumb blog_bg20">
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
       String email=(String)session.getAttribute("email");
       String status="accepted";
   try{
		PreparedStatement ps=con.prepareStatement("select * from lease where customeremail=? and status=?");
		ps.setString(1,email);
		ps.setString(2,status);
		 int count=0;
		rs=ps.executeQuery();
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
                  <h5>Cost Per Year:<span><%=rs.getInt(5)%></span></h5>

                   <h5>Lease For:<span><%=rs.getString(6)%></span></h5>
                  
                  <h5>No.of Years:<span><%=rs.getInt(7)%></span></h5>
                  
                  <h5>Plot Lease cost:<span><%=rs.getInt(8)%></span></h5>
                  
                  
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