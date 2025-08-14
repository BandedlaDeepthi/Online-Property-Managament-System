<%
if(session.getAttribute("email")==null)
{
	response.sendRedirect("admin.jsp");
}

%>



<header class="main_menu home_menu">
      <div class="container">
         <div class="row">
            <div class="col-lg-12">
               <nav class="navbar navbar-expand-lg navbar-light">
                  <a class="navbar-brand" href="adminhome.jsp"> Online&nbsp;<strong>Property Management</strong>&nbsp;System </a>
                  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav"
                     aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                     <span class="navbar-toggler-icon"></span>
                  </button>
                  <div class="collapse navbar-collapse main-menu-item" id="navbarNav">
                     <ul class="navbar-nav">
                      <li class="nav-item">
                           <a class="nav-link fas fa-home home-icon" href="adminhome.jsp">Home</a>
                        </li>
                       
                             <li class="nav-item dropdown">
                           <a class="nav-link dropdown-toggle fas fa-eye views-icon" href="#" id="navbarDropdown" role="button"
                              data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                              Views
                           </a>
                           <div class="dropdown-menu" aria-labelledby="navbarDropdown">
                              <a class="dropdown-item" href="adminviewcontact.jsp">view contacts</a>
                              <a class="dropdown-item" href="adminviewcustomer.jsp">view customers</a>
                              <a class="dropdown-item" href="adminviewvendor.jsp">view vendors</a>
                           </div>
                        </li>
                         <li class="nav-item dropdown">
                           <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button"
                              data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                              <i class="fas fa-bell notification-icon"></i>
                              Notifications
                           </a>
                           <div class="dropdown-menu" aria-labelledby="navbarDropdown">
                              <a class="dropdown-item" href="adminaddnotifications.jsp">
                              Add Notifications</a>
                              <a class="dropdown-item" href="adminviewnotifications.jsp">view Notifications</a>
                            
                           </div>
                        </li>
                        <li class="nav-item">
                           <a class="nav-link fas fa-key password-icon" href="adminchangepassword.jsp">Change Password</a>
                        </li>
                        <li class="nav-item">
                             <a class="nav-link fas fa-sign-out-alt logout-icon" href="adminlogout.jsp">Logout</a>
                             </li>
                     </ul>
                  </div>
               </nav>
            </div>
         </div>
      </div>
   </header>
   