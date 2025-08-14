<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<%@ include file="headlink.jsp" %>
</head>
<body>
<%@ include file="customerheader.jsp" %>
<section class="breadcrumb blog_bg33">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="breadcrumb_iner">
                        <div class="breadcrumb_iner_item">
                            <h2 style="text-shadow : 2px 2px black;"> Reviews </h2>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
<% 
    String vemail=request.getParameter("email");
String cemail=(String)session.getAttribute("email");
int plotid=Integer.parseInt(request.getParameter("plotid"));
%>
<form action="addvendorreviewprocessor.jsp" method="post">
<section class="m-5">


<div class="container">

<div class="col-md-4">
		<input class="form-control placeholder hide-on-focus mb-2" name="email" id="email" type="text" value="<%=vemail%>" readonly >
		<input class="form-control placeholder hide-on-focus mb-2" name="cemail" id="cemail" type="text" value="<%=cemail%>" readonly>
		<input class="form-control placeholder hide-on-focus mb-2" name="plotid" id="plotid" type="number" value="<%=plotid%>" readonly>
		<input class="form-control placeholder hide-on-focus mb-2" name="comments" id="comments" type="text" placeholder="Enter Review" required>
          <select class="form-control placeholder hide-on-focus mb-2"  name="rating" required>
                  <option  value="-1">Give Rating out of 5</option>
          <option  value="1">1</option>
          	<option  value="2">2</option>
          		<option  value="3">3</option>
          			<option  value="4">4</option>
          				<option  value="5">5</option>       
             </select>
      		<input class="button button-contactForm" type="submit">
      </div>
      </div>
      </section>




</form>

 <%@ include file="footer.jsp" %>
<%@ include file="script.jsp" %>
</body>
</html>