<%
if(session.getAttribute("email")==null)
{
	response.sendRedirect("customer.jsp");
}

%>

<header class="main_menu home_menu">
      <div class="container">
         <div class="row">
            <div class="col-lg-12">
               <nav class="navbar navbar-expand-lg navbar-light">
                  <a class="navbar-brand" href="customerhome.jsp"> Online&nbsp;<strong>Property Management</strong>&nbsp;System </a>
                  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav"
                     aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                     <span class="navbar-toggler-icon"></span>
                  </button>
                  <div class="collapse navbar-collapse main-menu-item" id="navbarNav">
                     <ul class="navbar-nav">
                     <li class="nav-item">
                           <a class="nav-link fas fa-home home-icon" href="customerhome.jsp">Home</a>
                        </li>
                       
                             <li class="nav-item dropdown">
                           <a class="nav-link dropdown-toggle fas fa-building properties-icon" href="#" id="navbarDropdown" role="button"
                              data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                              Properties
                           </a>
                           <div class="dropdown-menu" aria-labelledby="navbarDropdown">
                              <a class="dropdown-item" href="customeraddproperty.jsp">Add Property</a>
                              <a class="dropdown-item" href="customerviewallproperty.jsp">view all Property</a>
                              <a class="dropdown-item" href="customerviewmyproperty.jsp">view my Property</a>
                           </div>
                        </li>
                         <li class="nav-item dropdown">
                           <a class="nav-link dropdown-toggle fas fa-building properties-icon" href="#" id="navbarDropdown" role="button"
                              data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                              Customer Property
                           </a>
                           <div class="dropdown-menu" aria-labelledby="navbarDropdown">
                              <a class="dropdown-item" href="customervisited.jsp">Visited</a>
                              <a class="dropdown-item" href="customerowned.jsp">Owned</a>
                              <a class="dropdown-item" href="customerleased.jsp">Leased</a>
                           </div>
                        </li>
                        <li class="nav-item">
                           <a class="nav-link fas fa-store vendor-icon" href="customerviewvendor.jsp">View Vendor</a>
                        </li>
                        <li class="nav-item">
                             <a class="nav-link fas fa-bell notification-icon" href="customerviewnotifications.jsp">
                   View Notifications</a>
                             </li>
                         <li class="nav-item dropdown">
                           <a class="nav-link dropdown-toggle fas fa-user profile-icon" href="#" id="navbarDropdown" role="button"
                              data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                               My Profile
                           </a>
                           <div class="dropdown-menu" aria-labelledby="navbarDropdown">
                              <a class="dropdown-item fas fa-user profile-icon" href="customerviewprofile.jsp">Profile</a>
                              <a class="dropdown-item fas fa-key password-icon" href="customerchangepassword.jsp">Change Password</a>
                              <a class="dropdown-item fas fa-sign-out-alt logout-icon" href="customerlogout.jsp">Logout</a>
                           </div>
                        </li>
                     </ul>
                  </div>
               </nav>
            </div>
         </div>
      </div>
   </header>