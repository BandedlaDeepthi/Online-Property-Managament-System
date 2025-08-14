<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!doctype html>
<html lang="en">

<head>
<%@include file="headlink.jsp" %>
</head>

<body>
   <!--::menu part start::-->
   <%@include file="header.jsp" %>
   <!--::menu part end::-->

   <!--::breadcrumb part start::-->
   <section class="breadcrumb blog_bg6">
      <div class="container">
         <div class="row">
            <div class="col-lg-12">
               <div class="breadcrumb_iner">
                  <div class="breadcrumb_iner_item">
                     <h2 style="text-shadow : 2px 2px black;">Contact Us</h2>
                  </div>
               </div>
            </div>
         </div>
      </div>
   </section>
   <!--::breadcrumb part start::-->

  <!-- ================ contact section start ================= -->
  <section class="contact-section area-padding">
    <div class="container">
        <!-- <div class="d-none d-sm-block mb-5 pb-4">
        <div d="map" style="height: 480px;"></div>
        <script>
          function initMap() {
            var uluru = {lat: -25.363, lng: 131.044};
            var grayStyles = [
              {
                featureType: "all",
                stylers: [
                  { saturation: -90 },
                  { lightness: 50 }
                ]
              },
              {elementType: 'labels.text.fill', stylers: [{color: '#ccdee9'}]}
            ];
            var map = new google.maps.Map(document.getElementById('map'), {
              center: {lat: -31.197, lng: 150.744},
              zoom: 9,
              styles: grayStyles,
              scrollwheel:  false
            });
          }
          
        </script>
        <script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyDpfS1oRGreGSBU5HHjMmQ3o5NLw7VdJ6I&callback=initMap"></script>
        
      </div> -->


      <div class="row">
        <div class="col-12">
          <h2 class="contact-title">Get in Touch</h2>
        </div>
        <div class="col-lg-8">
          <form class="form-contact contact_form" action="contactprocess.jsp" method="post" >
            <div class="row">
             
              <div class="col-sm-12">
                <div class="form-group">
                  <input class="form-control mb-2 placeholder hide-on-focus" name="name"  type="text" placeholder="Enter your name" required>
              
                  <input class="form-control mb-2  placeholder hide-on-focus" name="email"  type="email" placeholder="Enter email address" required>
               
                  <input class="form-control mb-2 placeholder hide-on-focus" name="subject"  type="text" placeholder="Enter Subject" required>
             
                    <textarea class="form-control mb-2 placeholder hide-on-focus" name="message"  cols="30" rows="9" required placeholder="Enter Message"></textarea>
            
              <input type="submit" class="button button-contactForm" value="Send Message"/>
            </div>
            </div>
            </div>
            
          </form>
        </div>
        </div>
        </div>
        </section>
        <!-- <div class="col-lg-4">
          <div class="media contact-info">
            <span class="contact-info__icon"><i class="ti-home"></i></span>
            <div class="media-body">
              <h3><a href="">Buttonwood, California.</a></h3>
              <p>Rosemead, CA 91770</p>
            </div>
          </div>
          <div class="media contact-info">
            <span class="contact-info__icon"><i class="ti-tablet"></i></span>
            <div class="media-body">
              <h3><a href="tel:454545654">00 (440) 9865 562</a></h3>
              <p>Mon to Fri 9am to 6pm</p>
            </div>
          </div>
          <div class="media contact-info">
            <span class="contact-info__icon"><i class="ti-email"></i></span>
            <div class="media-body">
              <h3><a href="mailto:support@colorlib.com">support@colorlib.com</a></h3>
              <p>Send us your query anytime!</p>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>
  <!-- ================ contact section end ================= -->

 <!--::footer_part start::-->
 <%@include file="footer.jsp" %>
 <!--::footer_part end::-->
 
 <!-- jquery -->
 <%@include file="script.jsp" %>
</body>

</html>