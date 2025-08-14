<%
if(session.getAttribute("email")==null)
{
	response.sendRedirect("vendoorlogin.jsp");
}

%>

<header class="main_menu home_menu">
      <div class="container">
         <div class="row">
            <div class="col-lg-12">
               <nav class="navbar navbar-expand-lg navbar-light">
                  <a class="navbar-brand" href="vendorhome.jsp"> Online&nbsp;<strong>Property Management</strong>&nbsp;System </a>
                  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav"
                     aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                     <span class="navbar-toggler-icon"></span>
                  </button>
                  <div class="collapse navbar-collapse main-menu-item" id="navbarNav">
                     <ul class="navbar-nav">
                      <li class="nav-item">
                             <a class="nav-link fas fa-home home-icon" href="vendorhome.jsp">Home</a>
                             </li>
                     <li class="nav-item dropdown">
                           <a class="nav-link dropdown-toggle fas fa-building properties-icon" href="#" id="navbarDropdown" role="button"
                              data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                              Property
                           </a>
                           <div class="dropdown-menu" aria-labelledby="navbarDropdown">
                              <a class="dropdown-item" href="vendoraddproperty.jsp">Add Property</a>
                              <a class="dropdown-item" href="vendorviewproperty.jsp">view Property</a>
                            </div>
                             <li class="nav-item">
                           <a class="nav-link fas fa-bell notifications-icon" href="vendorviewnotifications.jsp">View Notifications</a>
                        </li>
                        <li class="nav-item">
                             <a class="nav-link fas fa-comment-dots review-icon" href="vendorviewreview.jsp">View Reviews</a>
                             </li>
                             <li class="nav-item dropdown">
                     <a class="nav-link dropdown-toggle fas fa-user profile-icon" href="#" id="navbarDropdown" role="button"
                              data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                               My Profile
                           </a>
                           <div class="dropdown-menu" aria-labelledby="navbarDropdown">
                              <a class="dropdown-item fas fa-user profile-icon" href="vendorviewprofile.jsp">Profile</a>
                              <a class="dropdown-item fas fa-user-edit update-profile-icon" href="vendorprofileupdate.jsp">Update Profile</a>
                              <a class="dropdown-item fas fa-key password-icon" href="vendorchangepassword.jsp">Change Password</a>
                              <a class="dropdown-item fas fa-sign-out-alt logout-icon" href="vendorlogout.jsp">Logout</a>
                              
                            </div>
                    </li>
                             </ul>
                  </div>
               </nav>
            </div>
         </div>
      </div>
   </header>