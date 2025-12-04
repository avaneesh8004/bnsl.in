<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Careers.aspx.cs" Inherits="Careers" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Careers | BNSL</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <link href="styles.css" rel="stylesheet">
       
      <link rel="icon" href="https://media.licdn.com/dms/image/v2/D4D0BAQG7U_dTRJkJRg/company-logo_200_200/company-logo_200_200/0/1702461242847?e=1744243200&v=beta&t=Thf5H4rPDTQw7i1XNK1AzD3N8PGEknl-3jxb2tYJxPQ">
        <!-- Google Web Fonts -->
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:ital,opsz,wght@0,9..40,100..1000;1,9..40,100..1000&family=Inter:slnt,wght@-10..0,100..900&display=swap" rel="stylesheet">

        <!-- Icon Font Stylesheet -->
        <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.15.4/css/all.css"/>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

        <!-- Libraries Stylesheet -->
        <link rel="stylesheet" href="lib2/animate/animate.min.css"/>
        <link href="lib2/lightbox/css/lightbox.min.css" rel="stylesheet">
        <link href="lib2/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">


        <!-- Customized Bootstrap Stylesheet -->
        <link href="css2/bootstrap.min.css" rel="stylesheet">

        <!-- Template Stylesheet -->
        <link href="css2/style.css" rel="stylesheet">
    <style>

/* General Styling */
body {
    font-family: 'Arial', sans-serif;
    margin: 0;
    padding: 0;
    background-color: #f0f4f8;
}

/* Header */
.header-container {
    background: linear-gradient(135deg, #0078d7, #00c4ff);
    color: white;
    padding: 5rem 1rem;
}

.header-container h1 {
    font-size: 3rem;
    margin-bottom: 0.5rem;
}

.header-container p {
    font-size: 1.25rem;
}


   
/* General Styling */
body {
    font-family: 'Poppins', sans-serif;
    margin: 0;
    padding: 0;
    background: linear-gradient(to right, #f3f4f6, #eef2f3);
    color: #333;
}

.careers-wrapper {
    padding: 30px;
    max-width: 1200px;
    margin: auto;
}

.careers-title {
    font-size: 42px;
    text-align: center;
    color: #2c3e50;
    font-weight: 700;
    margin-bottom: 10px;
}

.careers-description {
    text-align: center;
    font-size: 16px;
    color: #7f8c8d;
    margin-bottom: 40px;
}

/* Filter Bar */
.filter-bar {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    margin-bottom: 30px;
}

.search-bar {
    flex: 1;
    padding: 12px 15px;
    font-size: 16px;
    border: 2px solid #bdc3c7;
    border-radius: 25px;
    background-color: #fff;
    transition: border-color 0.3s;
}

.search-bar:focus {
    outline: none;
    border-color: #3498db;
}

.categories select {
    padding: 12px 15px;
    font-size: 16px;
    border: 2px solid #bdc3c7;
    border-radius: 25px;
    background-color: #fff;
    transition: border-color 0.3s;
}

.categories select:focus {
    outline: none;
    border-color: #3498db;
}

/* Job List */
.job-list {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
    gap: 20px;
}

/* Job Card */
.job-card {
    background: #ffffff;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
    overflow: hidden;
    transition: transform 0.3s, box-shadow 0.3s;
}

.job-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 12px 24px rgba(0, 0, 0, 0.2);
}

.job-card-content {
    padding: 20px;
}

.job-title {
    font-size: 22px;
    font-weight: 600;
    margin-bottom: 10px;
    color: #34495e;
}

.job-category {
    font-size: 14px;
    color: #95a5a6;
    margin-bottom: 20px;
}

.job-card h4 {
    font-size: 16px;
    color: #2c3e50;
    margin: 15px 0 10px;
    font-weight: 600;
}

.job-card ul {
    padding-left: 20px;
    margin-bottom: 20px;
}

.job-card ul li {
    font-size: 14px;
    color: #7f8c8d;
    margin-bottom: 5px;
}

.btn-apply {
    display: inline-block;
    padding: 10px 20px;
    background: linear-gradient(to right, #1abc9c, #16a085);
    color: #fff;
    font-weight: 600;
    text-transform: uppercase;
    border: none;
    border-radius: 25px;
    cursor: pointer;
    transition: background 0.3s;
    text-align: center;
}

.btn-apply:hover {
    background: linear-gradient(to right, #16a085, #1abc9c);
}

/* Modal Styling */
.modal {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background-color: rgba(0, 0, 0, 0.6);
    display: flex;
    justify-content: center;
    align-items: flex-start;
    padding-top: 50px; /* Adjust based on your needs */
    z-index: 1050;
}

.modal-content {
    margin-top: 50px; /* Ensures it starts below the navbar */
    background: #ffffff;
    padding: 30px;
    border-radius: 15px;
    max-width: 500px;
    width: 90%;
    max-height: 80vh; /* Restrict modal height to 80% of viewport */
    overflow-y: auto; /* Enable vertical scrolling if content exceeds height */
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
    position: relative;
}


.modal-content h2 {
    font-size: 24px;
    margin-bottom: 20px;
    color: #2c3e50;
}

.modal-content input,
.modal-content textarea {
    width: 100%;
    padding: 12px 15px;
    margin-bottom: 15px;
    border: 2px solid #bdc3c7;
    border-radius: 25px;
    font-size: 16px;
    transition: border-color 0.3s;
}

.modal-content input:focus,
.modal-content textarea:focus {
    outline: none;
    border-color: #3498db;
}

.modal-content .close {
    position: absolute;
    top: 15px;
    right: 15px;
    font-size: 20px;
    font-weight: bold;
    cursor: pointer;
    color: #7f8c8d;
}

.modal-content .btn {
    background: linear-gradient(to right, #e74c3c, #c0392b);
    color: #fff;
    padding: 10px 20px;
    border: none;
    border-radius: 25px;
    cursor: pointer;
    transition: background 0.3s;
    font-size: 16px;
    text-transform: uppercase;
}

.modal-content .btn:hover {
    background: linear-gradient(to right, #c0392b, #e74c3c);
}

/* Responsive Design */
@media (max-width: 768px) {
    .careers-title {
        font-size: 32px;
    }

    .filter-bar {
        flex-direction: column;
        align-items: stretch;
    }

    .search-bar,
    .categories select {
        width: 100%;
    }
}

/* Style the overall container for the filter section */
.filter-bar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 10px;
    background-color: #f4f7fc;
    border-radius: 8px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    margin-bottom: 20px;
}

/* Style the search input field */
.search-bar {
    padding: 10px 15px;
    font-size: 16px;
    border: 1px solid #ccc;
    border-radius: 5px;
    width: 50%;
    outline: none;
    transition: border 0.3s;
}

.search-bar:focus {
    border-color: #5c6bc0;
}

/* Style the category dropdown */
.category-dropdown {
    padding: 10px 15px;
    font-size: 16px;
    border: 1px solid #ccc;
    border-radius: 5px;
    background-color: #fff;
    color: #333;
    cursor: pointer;
    width: 30%;
    transition: border 0.3s, background-color 0.3s;
}

/* Style dropdown options on hover */
.category-dropdown:hover {
    background-color: #f0f4f8;
}

/* Focus state for the category dropdown */
.category-dropdown:focus {
    border-color: #5c6bc0;
    outline: none;
}

/* Style the option elements inside the dropdown */
.category-dropdown option {
    padding: 10px;
    font-size: 16px;
    color: #333;
    background-color: #fff;
}

/* Style the option when it is selected */
.category-dropdown option:checked {
    background-color: #5c6bc0;
    color: white;
}

/* Style the "All" option differently to indicate a default state */
.category-dropdown option[value="All"] {
    font-weight: bold;
    color: #777;
}
   /* Footer Styling */
footer {
    font-family: 'Roboto', sans-serif;
}

.social-icon {
    font-size: 1.5rem;
    transition: transform 0.3s ease, color 0.3s ease;
}

.social-icon:hover {
    transform: scale(1.2);
    color: #ffcc00;
}

.link-hover:hover {
    text-decoration: underline;
    color: #ffcc00;
}

h6.text-primary {
    color: #7c4dff !important;
}

footer p {
    color: #dcdcdc;
    font-size: 0.95rem;
}

footer hr {
    background-color: #7c4dff;
    height: 2px;
}

footer img {
    max-width: 100%;
    height: auto;
}

footer a {
    transition: color 0.3s ease;
}

footer a:hover {
    color: #7c4dff;
}

/* Footer Headings */
.footer-heading {
    font-family: 'Poppins', sans-serif;
    font-size: 1.2rem;
    color: #7c4dff;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 2px;
    margin-bottom: 15px;
    position: relative;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.2);
}

/* Horizontal Line */
.footer-hr {
    width: 60px;
    height: 3px;
    background-color: #7c4dff;
    border: none;
}

/* Links Hover Effect */
.link-hover:hover {
    text-decoration: underline;
    color: #ffcc00;
}
    .logo {
    background: linear-gradient(45deg, #ff7e5f, #feb47b);
    padding: 10px 15px;
    border-radius: 8px;
}

</style>
    </style>

</head>
<body>
<!-- Spinner Start -->
        <div id="spinner" class="show bg-white position-fixed translate-middle w-100 vh-100 top-50 start-50 d-flex align-items-center justify-content-center">
            <div class="spinner-border text-primary" style="width: 3rem; height: 3rem;" role="status">
                <span class="sr-only">Loading...</span>
            </div>
        </div>
        <!-- Spinner End -->
 
   <!-- Navbar & Hero Start -->
        <div class="container-fluid nav-bar px-0 px-lg-4 py-lg-0">
            <div class="container">
                <nav class="navbar navbar-expand-lg navbar-light"> 
                    <a href="#" class="navbar-brand p-0">
                        <div class="logo">
        <img src="https://www.bnsl.in/img/Bharat%20National%20Solutions%20Limited%20(150%20x%20100%20px)%20(500%20x%20200%20px).png" alt="Logo" style="height: 40px; width: auto;">
    </div>

                    </a>
                    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
                        <span class="fa fa-bars"></span>
                    </button>
                    <div class="collapse navbar-collapse" id="navbarCollapse">
                        <div class="navbar-nav mx-0 mx-lg-auto">
                            <a href="home.aspx" class="nav-item nav-link">Home</a>
                            <a href="AboutUs.aspx" class="nav-item nav-link">About</a>
                            <a href="Features.aspx" class="nav-item nav-link">Features</a>
                            <a href="Blogss.aspx" class="nav-item nav-link">Blog</a>
                            <a href="Careers.aspx" class="nav-item nav-link">Careers</a>
                            <a href="Contact.aspx" class="nav-item nav-link">Contact</a>
                            <div class="nav-btn px-3">
                                
                                <a href="#" class="btn btn-primary rounded-pill py-2 px-4 ms-3 flex-shrink-0"> Get a Quote</a>
                            </div>
                        </div>
                    </div>
                    <div class="d-none d-xl-flex flex-shrink-0 ps-4">
                        <a href="#" class="btn btn-light btn-lg-square rounded-circle position-relative wow tada" data-wow-delay=".9s">
                            <i class="fa fa-phone-alt fa-2x"></i>
                            <div class="position-absolute" style="top: 7px; right: 12px;">
                                <span><i class="fa fa-comment-dots text-secondary"></i></span>
                            </div>
                        </a>
                        <div class="d-flex flex-column ms-3">
                            <span>Call to Our Experts</span>
                            <a href="tel:+ 0123 456 7890"><span class="text-dark">Free: + 0123 456 7890</span></a>
                        </div>
                    </div>
                </nav>
            </div>
        </div>
        <!-- Navbar & Hero End -->


                <!-- Header Start -->
        <div class="container-fluid bg-breadcrumb">
            <div class="container text-center py-5" style="max-width: 900px;">
                <h4 class="text-white display-4 mb-4 wow fadeInDown" data-wow-delay="0.1s">Contact Us</h4>
                    
            </div>
        </div>
        <!-- Header End -->
    <form id="form1" runat="server">
        <!-- Header Section -->
       

      <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

<div class="careers-wrapper">
    <h1 class="careers-title">Join Our Amazing Team</h1>
    <p class="careers-description">
        We’re always looking for creative, talented individuals who are passionate about building innovative solutions. Explore our career opportunities and apply today!
    </p>

    <!-- Search Bar and Filters -->
   <div class="filter-bar">
    <input
        type="text"
        id="jobSearchInput"
        class="search-bar"
        placeholder="Search for jobs..."
    />
    <select id="categoryDropdown" class="category-dropdown">
        <option value="All">All</option>
        <option value="Engineering">Engineering</option>
        <option value="Marketing">Marketing</option>
        <option value="Sales">Sales</option>
        <option value="HR">HR</option>
    </select>
   <button id="searchButton" onclick="filterJobs()" style="background: linear-gradient(to right, #3498db, #2980b9); color: white; border: none; border-radius: 25px; padding: 10px 20px; font-size: 16px; font-weight: bold; cursor: pointer; transition: background 0.3s ease, transform 0.2s ease; box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);" onmouseover="this.style.transform='scale(1.05)'; this.style.background='linear-gradient(to right, #2980b9, #3498db)';" onmouseout="this.style.transform='scale(1)'; this.style.background='linear-gradient(to right, #3498db, #2980b9)';">Search</button>

</div>

    <!-- Job Listings -->
    <div id="jobList" class="job-list">
        <!-- Job cards will be dynamically added here -->
    </div>

    <!-- Apply Modal -->
    <div id="applicationModal" class="modal" style="display: none; margin-top:auto;">
        <div class="modal-content">
            <span class="close" onclick="closeApplicationForm()">&times;</span>
            <h2 class="form-title">Application Form</h2>
            <asp:UpdatePanel ID="updatePanelApplication" runat="server">
                <ContentTemplate>
                    <div class="application-form">
                        <input type="hidden" id="txtPosition" runat="server" />
                        <div class="form-group">
                            <label for="txtFirstNameApp" class="form-label">First Name</label>
                            <asp:TextBox
                                ID="txtFirstNameApp"
                                runat="server"
                                CssClass="form-control"
                                placeholder="Enter first name"
                                required="true"
                            ></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="txtLastNameApp" class="form-label">Last Name</label>
                            <asp:TextBox
                                ID="txtLastNameApp"
                                runat="server"
                                CssClass="form-control"
                                placeholder="Enter last name"
                                required="true"
                            ></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="txtEmailApp" class="form-label">Email</label>
                            <asp:TextBox
                                ID="txtEmailApp"
                                runat="server"
                                CssClass="form-control"
                                TextMode="Email"
                                placeholder="Enter email"
                                required="true"
                            ></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="ddlCourse" class="form-label">Course</label>
                            <asp:DropDownList
                                ID="ddlCourse"
                                runat="server"
                                CssClass="form-control"
                            >
                                <asp:ListItem Value="Btech">Btech</asp:ListItem>
                                <asp:ListItem Value="BCom">BCom</asp:ListItem>
                                <asp:ListItem Value="BCA">BCA</asp:ListItem>
                                <asp:ListItem Value="MCA">MCA</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="form-group">
                            <label for="txtExperienceApp" class="form-label">Experience (optional)</label>
                            <asp:TextBox
                                ID="txtExperienceApp"
                                runat="server"
                                CssClass="form-control"
                                placeholder="Enter experience"
                            ></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="txtResumeLink" class="form-label"
                                >Resume Link (Mandatory - Google Drive URL)</label
                            >
                            <asp:TextBox
                                ID="txtResumeLink"
                                runat="server"
                                CssClass="form-control"
                                placeholder="Enter Google Drive URL"
                                required="true"
                            ></asp:TextBox>
                        </div>
                        <div class="text-center mt-4">
                            <asp:Button
                                ID="btnSubmitApp"
                                runat="server"
                                Text="Submit Application"
                                CssClass="btn btn-submit"
                                OnClick="btnSubmitApp_Click"
                            />
                        </div>
                        <asp:Label
                            ID="lblStatusApp"
                            runat="server"
                            style="
                                display: none;
                                margin-top: 5px;
                                color: white;
                                background-color: #4caf50;
                                padding: 10px;
                                margin-bottom: 20px;
                                border-radius: 5px;
                                text-align: center;
                                width: 50%;
                                margin-left: auto;
                                margin-right: auto;
                                font-weight: bold;
                                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
                            "
                        />
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>
        </div>
    </div>
</div>

 

    <!-- Contact Start -->
<div class="container py-5">
    <div class="row g-4">
        <!-- Address -->
        <div class="col-md-6 col-lg-3 wow fadeInUp" data-wow-delay="0.2s">
            <div class="contact-add-item text-center p-4 border rounded shadow-sm">
                <div class="contact-icon text-primary mb-3">
                    <i class="fas fa-map-marker-alt fa-2x"></i>
                </div>
                <h4 class="mb-2">Address</h4>
                <p class="mb-0">123 Street New York, USA</p>
            </div>
        </div>
        <!-- Mail -->
        <div class="col-md-6 col-lg-3 wow fadeInUp" data-wow-delay="0.4s">
            <div class="contact-add-item text-center p-4 border rounded shadow-sm">
                <div class="contact-icon text-primary mb-3">
                    <i class="fas fa-envelope fa-2x"></i>
                </div>
                <h4 class="mb-2">Mail Us</h4>
                <p class="mb-0">info@example.com</p>
            </div>
        </div>
        <!-- Telephone -->
        <div class="col-md-6 col-lg-3 wow fadeInUp" data-wow-delay="0.6s">
            <div class="contact-add-item text-center p-4 border rounded shadow-sm">
                <div class="contact-icon text-primary mb-3">
                    <i class="fa fa-phone-alt fa-2x"></i>
                </div>
                <h4 class="mb-2">Telephone</h4>
                <p class="mb-0">(+012) 3456 7890</p>
            </div>
        </div>
        <!-- Website -->
        <div class="col-md-6 col-lg-3 wow fadeInUp" data-wow-delay="0.8s">
            <div class="contact-add-item text-center p-4 border rounded shadow-sm">
                <div class="contact-icon text-primary mb-3">
                    <i class="fab fa-firefox-browser fa-2x"></i>
                </div>
                <h4 class="mb-2">Website</h4>
                <p class="mb-0">yoursite@example.com</p>
            </div>
        </div>
    </div>
</div>


<div class="col-12 wow fadeInUp" data-wow-delay="0.2s">
    <div class="rounded">
        <iframe 
            class="rounded w-100" 
            style="height: 400px; border: 0;" 
            src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d28018.57213968286!2d77.33659953853697!3d28.62012444294469!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x390ce5456ef36d9f%3A0x3b7191b1286136c8!2sSector%2062%2C%20Noida%2C%20Uttar%20Pradesh!5e0!3m2!1sen!2sin!4v1737708463321!5m2!1sen!2sin" 
            allowfullscreen 
            loading="lazy" 
            referrerpolicy="no-referrer-when-downgrade">
        </iframe>
    </div>
</div>
      
        <!-- Contact End -->
    

      <footer class="text-center text-lg-start text-white" style="background-color: #1c2331;">
    <!-- Section: Social media -->
    <section class="d-flex justify-content-between p-4" style="background-color: #6351ce;">
        <!-- Left -->
        <div class="me-5">
            <span class="fw-bold">Get connected with us on social networks:</span>
        </div>
        <!-- Left -->

        <!-- Right -->
        <div>
            <a href="#" class="text-white me-4 social-icon">
                <i class="fab fa-facebook-f"></i>
            </a>
            <a href="#" class="text-white me-4 social-icon">
                <i class="fab fa-twitter"></i>
            </a>
            <a href="#" class="text-white me-4 social-icon">
                <i class="fab fa-google"></i>
            </a>
            <a href="#" class="text-white me-4 social-icon">
                <i class="fab fa-instagram"></i>
            </a>
            <a href="https://www.linkedin.com/company/bnsll/posts/?feedView=all" class="text-white me-4 social-icon">
                <i class="fab fa-linkedin"></i>
            </a>
            <a href="#" class="text-white me-4 social-icon">
                <i class="fab fa-github"></i>
            </a>
        </div>
        <!-- Right -->
    </section>
    <!-- Section: Social media -->

    <!-- Section: Links -->
    <section class="py-5">
        <div class="container text-center text-md-start">
            <div class="row mt-3">
                <!-- Company Logo -->
                <div class="col-md-3 col-lg-4 col-xl-3 mx-auto mb-4">
                    <img src="https://www.bnsl.in/assests/img/Bharat%20National%20Solutions%20Limited%20(150%20x%20100%20px)%20(500%20x%20200%20px).png" alt="Company Logo" class="img-fluid mb-3">
                    <p>Your trusted partner for software solutions and ERP management.</p>
                </div>

                <!-- Products -->
              <!-- Products -->
<div class="col-md-2 col-lg-2 col-xl-2 mx-auto mb-4">
    <h6 class="footer-heading">Products</h6>
    <hr class="mb-4 mt-0 mx-auto footer-hr">
    <p><a href="#" class="text-white text-decoration-none link-hover">Software Development</a></p>
    <p><a href="#" class="text-white text-decoration-none link-hover">College ERP</a></p>
    <p><a href="#" class="text-white text-decoration-none link-hover">Universities ERP Management</a></p>
    <p><a href="#" class="text-white text-decoration-none link-hover">Customize Software</a></p>
    <p><a href="#" class="text-white text-decoration-none link-hover">Software Support</a></p>
</div>

<!-- Useful Links -->
<div class="col-md-3 col-lg-2 col-xl-2 mx-auto mb-4">
  <!-- Links -->
  <h6 class="footer-heading">Useful links</h6>
  <hr
    class="mb-4 mt-0 d-inline-block mx-auto"
    style="width: 60px; background-color: #7c4dff; height: 2px"
  />
  <p>
    <a href="home.aspx" class="text-white">Home</a>
  </p>
  <p>
    <a href="AboutUs.aspx" class="text-white">About</a>
  </p>
  <p>
    <a href="Features.aspx" class="text-white">Features</a>
  </p>
  <p>
    <a href="Careers.aspx" class="text-white">Career</a>
  </p>
</div>

<!-- Contact -->
<div class="col-md-4 col-lg-3 col-xl-3 mx-auto mb-md-0 mb-4">
    <h6 class="footer-heading">Contact</h6>
    <hr class="mb-4 mt-0 mx-auto footer-hr">
    <p><i class="fas fa-home mr-3"></i> Noida, Uttar Pradesh</p>
    <p><i class="fas fa-envelope mr-3"></i> info@example.com</p>
    <p><i class="fas fa-phone mr-3"></i> + 01 234 567 88</p>
    <p><i class="fas fa-print mr-3"></i> + 01 234 567 89</p>
</div>

            </div>
        </div>
    </section>
</footer>
  <!-- Back to Top -->
        <a href="#" class="btn btn-primary btn-lg-square rounded-circle back-to-top"><i class="fa fa-arrow-up"></i></a>   

        
        <!-- JavaScript Libraries -->
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.4/jquery.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
        <script src="lib2/wow/wow.min.js"></script>
        <script src="lib2/easing/easing.min.js"></script>
        <script src="lib2/waypoints/waypoints.min.js"></script>
        <script src="lib2/counterup/counterup.min.js"></script>
        <script src="lib2/lightbox/js/lightbox.min.js"></script>
        <script src="lib2/owlcarousel/owl.carousel.min.js"></script>
        

        <!-- Template Javascript -->
        <script src="js2/main.js"></script>
<script>
   
// Sample job data
// Sample job data with 5 jobs for each category
const jobs = [
    // Engineering Jobs
    {
        title: "Software Developer",
        category: "Engineering",
        requirements: ["JavaScript", "React.js", "Node.js", "SQL"],
        details: ["Develop web applications", "Collaborate with teams", "Write unit tests"]
    },
    {
        title: "Backend Developer",
        category: "Engineering",
        requirements: ["Java", "Spring Boot", "MySQL", "API Design"],
        details: ["Design and implement backend services", "Optimize database queries", "Collaborate with frontend teams"]
    },
    {
        title: "Full Stack Developer",
        category: "Engineering",
        requirements: ["HTML", "CSS", "JavaScript", "Node.js", "Express"],
        details: ["Build both front-end and back-end of applications", "Work with RESTful APIs", "Ensure the application is responsive"]
    },
    {
        title: "DevOps Engineer",
        category: "Engineering",
        requirements: ["Docker", "Kubernetes", "AWS", "CI/CD"],
        details: ["Implement automation", "Maintain cloud infrastructure", "Monitor system performance"]
    },
    {
        title: "Machine Learning Engineer",
        category: "Engineering",
        requirements: ["Python", "TensorFlow", "Scikit-learn", "Data Analysis"],
        details: ["Develop machine learning models", "Preprocess datasets", "Improve model performance"]
    },

    // Marketing Jobs
    {
        title: "Digital Marketing Specialist",
        category: "Marketing",
        requirements: ["SEO", "Google Ads", "Analytics", "Content Marketing"],
        details: ["Manage online campaigns", "Track campaign performance", "Write SEO-friendly content"]
    },
    {
        title: "Content Strategist",
        category: "Marketing",
        requirements: ["SEO", "Copywriting", "Social Media", "Creative Thinking"],
        details: ["Develop content strategies", "Manage content calendars", "Create engaging content"]
    },
    {
        title: "Brand Manager",
        category: "Marketing",
        requirements: ["Branding", "Marketing Campaigns", "Product Marketing", "Market Research"],
        details: ["Oversee brand development", "Analyze market trends", "Develop brand strategies"]
    },
    {
        title: "Social Media Manager",
        category: "Marketing",
        requirements: ["Social Media", "Content Creation", "Instagram", "Facebook Ads"],
        details: ["Manage social media accounts", "Create engaging content", "Monitor social media performance"]
    },
    {
        title: "SEO Specialist",
        category: "Marketing",
        requirements: ["SEO", "Keyword Research", "Google Analytics", "Link Building"],
        details: ["Improve search engine rankings", "Perform keyword research", "Monitor SEO performance"]
    },

    // Sales Jobs
    {
        title: "Sales Executive",
        category: "Sales",
        requirements: ["Sales Strategies", "CRM", "Negotiation Skills"],
        details: ["Generate sales leads", "Manage client accounts", "Track sales performance"]
    },
    {
        title: "Account Manager",
        category: "Sales",
        requirements: ["Client Relations", "Negotiation", "B2B Sales", "CRM"],
        details: ["Maintain client relationships", "Negotiate contracts", "Monitor sales pipelines"]
    },
    {
        title: "Sales Manager",
        category: "Sales",
        requirements: ["Sales Strategy", "Team Management", "Forecasting", "Sales Reporting"],
        details: ["Lead sales teams", "Implement sales strategies", "Forecast sales targets"]
    },
    {
        title: "Business Development Executive",
        category: "Sales",
        requirements: ["Lead Generation", "Cold Calling", "Sales Presentations", "Networking"],
        details: ["Identify new business opportunities", "Build relationships with clients", "Close sales deals"]
    },
    {
        title: "Sales Director",
        category: "Sales",
        requirements: ["Team Leadership", "Sales Target Achievement", "Strategic Planning", "Market Analysis"],
        details: ["Oversee sales department", "Develop sales strategies", "Track sales goals"]
    },

    // HR Jobs
    {
        title: "HR Specialist",
        category: "HR",
        requirements: ["Recruitment", "Employee Relations", "HR Policies"],
        details: ["Manage recruitment processes", "Oversee employee relations", "Implement HR policies"]
    },
    {
        title: "HR Manager",
        category: "HR",
        requirements: ["Recruitment", "HR Strategy", "Employee Engagement", "Conflict Resolution"],
        details: ["Manage HR team", "Oversee employee relations", "Develop HR policies"]
    },
    {
        title: "Payroll Specialist",
        category: "HR",
        requirements: ["Payroll Management", "Tax Filing", "Compliance", "Accounting Software"],
        details: ["Ensure timely payroll processing", "Handle employee tax filings", "Ensure compliance with labor laws"]
    },
    {
        title: "Talent Acquisition Specialist",
        category: "HR",
        requirements: ["Recruiting", "Interviewing", "Job Postings", "Candidate Sourcing"],
        details: ["Source and recruit candidates", "Conduct interviews", "Collaborate with hiring managers"]
    },
    {
        title: "HR Assistant",
        category: "HR",
        requirements: ["Recruitment Support", "Employee Records", "HR Software", "Onboarding"],
        details: ["Assist with recruitment processes", "Maintain employee records", "Coordinate employee onboarding"]
    }
];

// Dynamically render jobs
function renderJobs(jobsToRender) {
    const jobList = document.getElementById("jobList");
    jobList.innerHTML = "";  // Clear existing job cards

    if (jobsToRender.length === 0) {
        jobList.innerHTML = "<p>No jobs found.</p>";
    }

    jobsToRender.forEach(job => {
        const jobCard = document.createElement("div");
        jobCard.classList.add("job-card");
        jobCard.innerHTML = `
            <div class="job-card-content">
                <h3 class="job-title">${job.title}</h3>
                <p class="job-category"><strong>Category:</strong> ${job.category}</p>
                <h4>Requirements:</h4>
                <ul>${job.requirements.map(req => `<li>${req}</li>`).join("")}</ul>
                <h4>Details:</h4>
                <ul>${job.details.map(detail => `<li>${detail}</li>`).join("")}</ul>
                <button class="btn btn-apply" onclick="showApplicationForm('${job.title}')">Apply</button>
            </div>
        `;
        jobList.appendChild(jobCard);
    });
}

// Filter jobs based on category and search term
function filterJobs() {
    const searchTerm = document.getElementById("jobSearchInput").value.toLowerCase();
    const selectedCategory = document.getElementById("categoryDropdown").value;

    const filteredJobs = jobs.filter(job => {
        const matchesSearchTerm = job.title.toLowerCase().includes(searchTerm) || job.category.toLowerCase().includes(searchTerm);
        const matchesCategory = selectedCategory === "All" || job.category === selectedCategory;
        return matchesSearchTerm && matchesCategory;
    });

    renderJobs(filteredJobs);
}

// Show application form
function showApplicationForm(position) {
    const modal = document.getElementById("applicationModal");
    const positionField = document.getElementById("txtPosition");
    
    modal.style.display = "block"; // Show the modal
    positionField.value = position; // Set the job position in the hidden field
}

// Close application form
function closeApplicationForm() {
    const modal = document.getElementById("applicationModal");
    modal.style.display = "none"; // Hide the modal
}

// Close the modal when clicking outside it
window.onclick = function(event) {
    const modal = document.getElementById("applicationModal");
    if (event.target === modal) {
        modal.style.display = "none"; // Close the modal if the user clicks outside of it
    }
}

// Initial render
renderJobs(jobs);


</script>
</form>
</body>
</html>
   
