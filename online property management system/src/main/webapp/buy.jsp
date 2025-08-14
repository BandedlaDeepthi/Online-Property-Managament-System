<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<%@ include file="headlink.jsp" %>
</head>
<body>
<%@ include file="customerheader.jsp" %>
<div style="background-color:;">
<section class="breadcrumb blog_bg34">
      <div class="container">
         <div class="row">
            <div class="col-lg-12">
               <div class="breadcrumb_iner">
                  <div class="breadcrumb_iner_item">
                     <h2 style="text-shadow : 2px 2px black;">Buy</h2>
                  </div>
               </div>
            </div>
         </div>
      </div>
   </section>
   <%@ include file="connect.jsp" %>
 <%
  int plotid=Integer.parseInt(request.getParameter("plotid"));
  
 long plottotalcost=Long.parseLong(request.getParameter("totalplotcost"));

  String email=request.getParameter("email");
  String cemail=(String)session.getAttribute("email");
 %>
 <section class="m-5">

<div class="container">

<div class="col-md-4 mt=5">
  <form class="form-contact contact_form" action="buyprocess.jsp" method="post" >
               <input class="form-control  hide-on-focus mb-2" name="email" id="email"  value="<%=email%>" type="hidden" readonly required>
              <input class="form-control  hide-on-focus mb-2" name="cemail" id="cemail"  value="<%=cemail%>" type="hidden" readonly required>
            <label>Plot ID:</label>
            <input class="form-control  hide-on-focus mb-2" name="plotid" id="plotid"  value="<%=plotid%>" type="number" readonly required>
            <label>Plot Total Cost:</label>
           <input class="form-control  hide-on-focus mb-2" name="plottotalcost" id="plottotalcost" value="<%=plottotalcost%>" type="number" readonly required>
           
       	  
                  <input type="submit" value="Buy" class="btn btn-info"/> 
           
  </form>
  </div>
  </div>
  </section>
 <script> 

	
        function getTotalCost(){
       	 var costperyear=parseInt(document.getElementById("leasecostperyear").value);
       		 var years=parseInt(document.getElementById("noofyears").value);
       		 console.log(years);
       		 var totalplotcostforlease=(costperyear*years);
              document.getElementById("totalleasecost").value=totalplotcostforlease;
 
       	  }
       	  
 </script>
 </div>
 <%@ include file="footer.jsp" %>
<%@ include file="script.jsp" %>
</body>
</html>