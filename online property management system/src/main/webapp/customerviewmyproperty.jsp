<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.* ,java.sql.Date ,com.oreilly.servlet.*,java.util.*,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<%@ include file="headlink.jsp" %>
</head>
<body>
<%@ include file="customerheader.jsp" %>
<section class="breadcrumb blog_bg24">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="breadcrumb_iner">
                        <div class="breadcrumb_iner_item">
                            <h2 style="text-shadow : 2px 2px black;"> View My Property </h2>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    
    <%@ include file="connect.jsp" %>
    
 <%  
  String cemail=(String)session.getAttribute("email");
 
 %>
 <section class="blog_area area-padding">
    <div class="container">
      <div class="row">
        <div class="col-lg-12 ">
          <div class="row ">
  <%
   try{
		PreparedStatement ps=con.prepareStatement("select * from properties where email=?");
		ps.setString(1,cemail);
		rs=ps.executeQuery();
		int count=0;
		while(rs.next())
		{
			count++;
%>
 <div class="col-lg-5">
 <article class="blog_item">
  <div class="blog_details" style="background-color:#CBC3E3;">
		 <div class="blog_item_img">
                <div class="blog_item_img">
                <img class="card-img rounded-0" style="height:50vh;width:100vh;" src="customerviewallpropertydisplay.jsp?temp=<%=rs.getInt(1)%>">
                
              </div> 

              
                <a class="d-inline-block mt-2" >
                
               <h5 >Seller Type:<span><%=rs.getString(3)%></span></h5>
                  
                 <h5>Plot ID:<span><%=rs.getInt(1)%></span></h5>
                 
                  <h5>Plot for:<span><%=rs.getString(22)%></span></h5>
                 
                  <h5>Plot Owner:<span><%=rs.getString(18)%></span></h5>

                   <h5>Email:<span><%=rs.getString(2)%></span></h5>
                  
                  <h5>Plot Measure(sq.yards):<span><%=rs.getString(10)%></span></h5>
                  
                  <h5>Plot Total cost:<span><%=rs.getInt(10)%></span></h5>
                  
                   <div>
                  <a class="btn btn-info" href="customervisitors.jsp?id=<%=rs.getInt(1)%>&email=<%=rs.getString(2)%>"> visitors</a>
                 <a class="btn btn-info" href="viewleased.jsp?id=<%=rs.getInt(1)%>&email=<%=rs.getString(2)%>"> Leased</a>
                 <a class="btn btn-info" href="viewbuyers.jsp?id=<%=rs.getInt(1)%>&email=<%=rs.getString(2)%>"> Buyers</a>
                  <a class="btn btn-info" href="customerreviews.jsp?id=<%=rs.getInt(1)%>&email=<%=rs.getString(2)%>"> Reviews</a>
                  
                   
                    </div> 
                </a>
                
                <ul class="blog-info-link">
                </ul>
              </div>
             </div>
            </article>
            </div>
		<%
		
		}
		if(count==0)
		{
			%>
			<h5>No Data Found</h5>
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
</body>
</html>