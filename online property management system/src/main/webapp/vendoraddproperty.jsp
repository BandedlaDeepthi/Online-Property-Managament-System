<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*,com.oreilly.servlet.*,java.util.*,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<%@ include file="headlink.jsp" %>

</head>
<body>
<%@ include file="vendorheader.jsp" %>
<div style="background-color:#CBC3E3;">
<section class="breadcrumb blog_bg36">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="breadcrumb_iner">
                        <div class="breadcrumb_iner_item">
                            <h2 style="text-shadow : 2px 2px black;"> Add Property</h2>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <% 
    String email=(String)session.getAttribute("email");
    %>
<section class="m-5">
<div class="container">

<div class="col-md-4">
  <form class="form-contact contact_form" enctype="multipart/form-data" action="vendoraddpropertyprocess.jsp" method="post" >
  	<div class="form-group">
    	  <input class="form-control placeholder hide-on-focus mb-3 mt-2" name="email" type="email" value="<%=email%>" required>
    	  <input class="form-control placeholder hide-on-focus mb-3" name="title"  type="text" placeholder="Enter Title" required>
          <input class="form-control placeholder hide-on-focus mb-2" name="propertyimg" type="file" accept=".jpeg,.png,.jpg" required>
          <input class="form-control placeholder hide-on-focus mb-2" name="registrationno" type="text" placeholder="Enter Registration Number" required>
          <input class="form-control placeholder hide-on-focus mb-3" name="mobileno"  pattern=[6-9]{1}[0-9]{9} type="tel" placeholder="Enter Mobile Number" required>
       	  <input class="form-control placeholder hide-on-focus mb-2" name="customer" type="text" placeholder="Enter Customer" value="vendor" required>
       	  <select class="form-control placeholder hide-on-focus mb-2" name="layout" required>
          	<option class="form-control placeholder hide-on-focus mb-2">Select Layout</option>
          		<option class="form-control placeholder hide-on-focus mb-2" value="municipality">Municipality</option>
          			<option class="form-control placeholder hide-on-focus mb-2" value="hdmc">HDMC</option>
          				<option class="form-control placeholder hide-on-focus mb-2" value="gramapanchayat">Grama Panchayat</option>         
          				   <option class="form-control placeholder hide-on-focus mb-2" value="dtcp">DTCP</option>
          				
          				 </select>
       	  <input class="form-control  hide-on-focus mb-2" name="onesquarefeet" id="onesquarefeet" onkeyup="getTotalCost()"  type="number" placeholder="Enter One Square feet" required>
       	  <input class="form-control  hide-on-focus mb-2" name="onesquarefeetcost" id="onesquarefeetcost" onkeyup="getTotalCost()"  type="number" placeholder="Enter One Square feet Cost" required/>
       	  <input class="form-control  hide-on-focus mb-2" name="totalsquarefeets" id="totalsquarefeets" onkeyup="getTotalCost()"  type="number" placeholder="Enter total no.of Square feets" required/>
       	  
       	  <input class="form-control  hide-on-focus mb-2" name="totalplotcost" id="totalplotcost"  type="number" readonly placeholder="Enter total Plot Cost" required>
       	  
       	  <div class="mt-2">
          	<strong>Verification:</strong>
          <input name="verification" type="radio" value="Yes" required/>Yes
          <input class="radio" name="verification" type="radio" value="No" >No
          </div>
       	  <input class="form-control placeholder hide-on-focus mb-2" name="address" type="text" placeholder="Enter Property Address" required>
   		  <input class="form-control placeholder hide-on-focus mb-2" type="text" name="city" placeholder="Enter City" required/>
   		  <input class="form-control placeholder hide-on-focus mb-2" type="text" name="location" placeholder="Enter Location" required/>
   	   	  <input class="form-control placeholder hide-on-focus mb-2" type="text" name="nearbylandmark" placeholder="Enter Near by Landmark" required/>
   	   	  
   	   	  <div class="mt-2">
          <strong>Is Negotiable?</strong>
          <input name="negotiation" type="radio" value="Yes" required/>Yes
          <input  name="negotiation" type="radio" value="No" >No
          </div>
   	   	  <input class="form-control placeholder hide-on-focus mb-2" type="text" name="owner" placeholder="Enter Owner Name" required/>
   	   	  <div class="mt-2">
          	<strong>Legal Status:</strong>
          <input name="legalstatus" type="radio" value="Yes" required/>Yes
          <input  name="loanavaiable" type="radio" value="No" >No
          </div>
          <select class="form-control placeholder hide-on-focus mb-2" name="faceside" required>
          	<option value="-1">select Faceside</option>
          		<option  value="east">East</option>
          			<option  value="west">West</option>
          				<option  value="north">North</option>
          					<option  value="south">South</option>
          </select>
          <div class="mt-2">
          <strong>Loan Available:</strong>
          <input name="loanavailable" type="radio" value="Yes" required/>Yes
          <input name="loanavailable" type="radio" value="No" >No
          </div>
          <br>
        <select class="form-control placeholder hide-on-focus mb-2"  name="plottype" required>
          <option value="-1"> Select Plot Type</option>
          	<option value="lease">Lease</option>
          		<option  value="sale">Sale</option>
          			<option  value="rent">Rent</option>
          </select>
           <input class="form-control placeholder hide-on-focus mb-2" type="number" name="leasecostperyear" placeholder="Enter Lease Cost per Year" required/>
          
        <select class="form-control placeholder hide-on-focus mb-2"  name="plot" required>
                  <option  value="-1">Select plot</option>
          <option  value="residential">Residential</option>
          	<option  value="commercial">Commercial</option>
          		<option  value="agriculture">Agriculture</option>
          			<option  value="revenue">Revenue</option>
          				<option  value="industrial">Industrial</option>
          </select>
          <strong>Facilities Available:</strong>
          <br>
          <input name="facilitiesavailable" type="checkbox" value="swimming pool" required/>Swimming Pool
          <br>
          <input name="facilitiesavailable" type="checkbox" value="open space"/>Open Space
          <br>
          <input name="facilitiesavailable" type="checkbox" value="garden"/>Garden
          <br>
           <select class="form-control placeholder hide-on-focus mb-2"  name="plottag" required>
                  <option  value="1">Select plot Tag</option>
          <option  value="new">New</option>
          	<option  value="resale">Resale</option>
          		
          </select>
          <input class="form-control placeholder hide-on-focus mb-2" type="text" name="description" placeholder="Write Discription" required/>
          <input class="form-control placeholder hide-on-focus mb-2" name="document" type="file" accept=".jpeg,.png,.jpg,.pdf,.doc" required>
                            <input type="submit" class="btn btn-warning"/> 
          
          </div>
  </form>
  </div>
  </div>
</section>

<script> 

	
        function getTotalCost(){
       	 var onesquarefeet=parseInt(document.getElementById("onesquarefeet").value);
       		 var onesquarefeetcost=parseInt(document.getElementById("onesquarefeetcost").value);
       		 var totalsquarefeets=parseInt(document.getElementById("totalsquarefeets").value);
       		 console.log(totalsquarefeets);
       		 var totalplotcostperrate=(onesquarefeetcost*totalsquarefeets)/onesquarefeet;
              document.getElementById("totalplotcost").value=totalplotcostperrate;
 
       	  }
       	  
 </script>
 </div>
<%@ include file="footer.jsp" %>
<%@ include file="script.jsp" %>
</body>
</html>