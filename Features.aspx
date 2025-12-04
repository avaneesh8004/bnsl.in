<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Features.aspx.cs" Inherits="Features" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8">
        <title>Features</title>
        <meta content="width=device-width, initial-scale=1.0" name="viewport">
        <meta content="" name="keywords">
        <meta content="" name="description">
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


  <style>
  body {
    font-family: 'Arial', sans-serif;
    background-color: #f8f9fa;
    margin: 0;
    padding: 0;
  }
  


.container1 {
    display: flex;
    flex-direction: row;
    width: 100%;
}

.sidebar {
    width: 400px;
    background-color: #2c3e50;
    color: #ecf0f1;
    padding: 20px;
    box-shadow: 2px 0 5px rgba(0, 0, 0, 0.1);
}

.sidebar h2 {
    margin-bottom: 20px;
    font-size: 20px;
    text-align: center;
    color: #ecdbba;
}

.sidebar ul {
    list-style: none;
    padding: 0;
}

.sidebar ul li {
    padding: 10px;
    cursor: pointer;
    border-radius: 5px;
    transition: all 0.3s ease;
}

.sidebar ul li:hover {
    background-color: #34495e;
}

.content {
    flex-grow: 1;
    padding: 20px;
    background-color: #ffffff;
    overflow-y: auto;
}

.content h1 {
    font-size: 24px;
    color: #34495e;
}

#detailed-content {
    margin-top: 20px;
}

#detailed-content ul {
    list-style-type: none;
    padding: 0;
}

#detailed-content li {
    margin-bottom: 10px;
    padding: 10px;
    background-color: #f9f9f9;
    border-left: 4px solid #34495e;
    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
    transition: all 0.3s ease;
}

#detailed-content li:hover {
    background-color: #f0f8ff;
    border-left: 4px solid #2c3e50;
}
    .logo {
    background: linear-gradient(45deg, #ff7e5f, #feb47b);
    padding: 10px 15px;
    border-radius: 8px;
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


  </style>
<%--
  <script>

    document.addEventListener("DOMContentLoaded", function () {
        const toggle = document.getElementById("toggle");
        const menu = document.getElementById("menu");

        toggle.addEventListener("click", function () {
            menu.classList.toggle("show");
        });
    });
</script>--%>

  

</head>

<body>
 <form id="form1" runat="server">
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
                        <!-- <img src="img/logo.png" alt="Logo"> -->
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
    <div class="container text-center py-3" style="max-width: 900px;">
        <h4 class="text-white display-4 mb-3 wow fadeInDown" data-wow-delay="0.1s">Our Features</h4>
    </div>
</div>

        <!-- Header End -->
 

<div class="container1" style="margin-top:50px">
    <nav class="sidebar">
                  <h3 style="font-size: 1.6em; font-weight: normal;  color: #ecdbba; margin-bottom: 15px; text-transform: capitalize;">
   Main Categories
</h3>
        <ul>
            <li class="category" data-category="school">School</li>
            <li class="category" data-category="college">College</li>
            <li class="category" data-category="custom">Custom</li>
        </ul>
        <div class="subcategories">
           <h3 style="font-size: 1.6em; font-weight: normal;  color: #ecdbba; margin-bottom: 15px; text-transform: capitalize;">
    Subcategories
</h3>

            <ul id="subcategory-list">
                <!-- Subcategories will load here dynamically -->
            </ul>
        </div>
    </nav>
<main class="content">
    <h1 id="main-heading" style="color: #1e90ff; font-size: 2.8em; font-weight: bold; margin-bottom: 15px; text-shadow: 1px 1px 2px #aaa;">
        Empowering Innovation: Your Partner in ERP & Custom Software Solutions 🌟
    </h1>
    <p id="main-content" style="font-size: 1.2em; line-height: 1.8; margin-bottom: 25px; color: #444;">
        Transform your vision into reality with cutting-edge ERP systems and tailored software solutions. Whether you're an educational institution streamlining processes or a business seeking bespoke applications, we deliver tools to enhance efficiency, collaboration, and growth. Explore our offerings and discover how we can shape your future with technology-driven innovation.
    </p>
    <div id="detailed-content" style="margin-top: 20px;">
        <!-- Detailed points for subcategories will load here dynamically -->
    </div>
</main>

</div>

 <!-- Contact Start -->
       <asp:ScriptManager ID="ScriptManager1" runat="server" />
<div class="container-fluid contact bg-light py-5">
    <div class="container py-5">
        <div class="text-center mx-auto pb-5 wow fadeInUp" data-wow-delay="0.2s" style="max-width: 800px;">
            <h4 class="text-primary">Contact Us</h4>
            <h1 class="display-4 mb-4">If you have any comments please apply now</h1>
        </div>
        <div class="row g-5">
            <div class="col-xl-6 wow fadeInLeft" data-wow-delay="0.2s">
                <div class="contact-img d-flex justify-content-center">
                    <div class="contact-img-inner">
                        <img src="https://static.vecteezy.com/system/resources/previews/014/549/640/non_2x/contact-us-via-email-phone-or-office-location-communicate-with-customer-or-client-business-information-or-channel-for-business-contact-concept-businessman-with-telephone-email-and-location-pin-vector.jpg" class="img-fluid w-100" alt="Image">
                    </div>
                </div>
            </div>
            <div class="col-xl-6 wow fadeInRight" data-wow-delay="0.4s">
                <div>
                    <h4 class="text-primary">Send Your Message</h4>
                
                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                        <ContentTemplate>
                            <asp:Label ID="lblStatus" runat="server" CssClass="text-success" Visible="false"></asp:Label>
                            <asp:Label ID="lblError" runat="server" CssClass="text-danger" Visible="false"></asp:Label>
                            <form>
                                <div class="row g-3">
                                    <div class="col-lg-12 col-xl-6">
                                        <div class="form-floating">
                                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control border-0" placeholder="Your Name"></asp:TextBox>
                                            <label for="txtName">Your Name</label>
                                            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="Name is required" ForeColor="Red" Display="Dynamic" />
                                        </div>
                                    </div>
                                    <div class="col-lg-12 col-xl-6">
                                        <div class="form-floating">
                                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control border-0" TextMode="Email" placeholder="Your Email"></asp:TextBox>
                                            <label for="txtEmail">Your Email</label>
                                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" ForeColor="Red" Display="Dynamic" />
                                            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" 
                                                ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$" 
                                                ErrorMessage="Invalid email format" ForeColor="Red" Display="Dynamic" />
                                        </div>
                                    </div>
                                    <div class="col-lg-12 col-xl-6">
                                        <div class="form-floating">
                                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control border-0" placeholder="Phone"></asp:TextBox>
                                            <label for="txtPhone">Your Phone</label>
                                            <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone is required" ForeColor="Red" Display="Dynamic" />
                                            <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="txtPhone" 
                                                ValidationExpression="^\d{10}$" ErrorMessage="Phone number should be 10 digits" ForeColor="Red" Display="Dynamic" />
                                        </div>
                                    </div>
                                    <div class="col-lg-12 col-xl-6">
                                        <div class="form-floating">
                                            <asp:TextBox ID="txtProject" runat="server" CssClass="form-control border-0" placeholder="Project"></asp:TextBox>
                                            <label for="txtProject">Your Project</label>
                                        </div>
                                    </div>
                                    <div class="col-12">
                                        <div class="form-floating">
                                            <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control border-0" placeholder="Subject"></asp:TextBox>
                                            <label for="txtSubject">Subject</label>
                                        </div>
                                    </div>
                                    <div class="col-12">
                                        <div class="form-floating">
                                            <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control border-0" TextMode="MultiLine" Rows="4" placeholder="Leave a message here"></asp:TextBox>
                                            <label for="txtMessage">Message</label>
                                        </div>
                                    </div>
                                    <div class="col-12">
                                        <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary w-100 py-3" Text="Send Message" OnClick="btnSubmit_Click" />
                                    </div>
                                </div>
                            </form>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </div>
            </div>
        </div>
    </div>
</div>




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
       </div>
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



    </form>
    <script>
  const categories = {
    school: {
        name: "School ERP",
        description: "Comprehensive modules to manage every aspect of school operations effectively.",
        keyFeatures: [
            "Centralized data management for students and staff.",
            "Real-time attendance and performance tracking.",
            "Integrated communication tools for parents and teachers.",
        ],
        subcategories: {
            "Admissions Management": [
                "📋 **Seamless Application Process**: Streamline admissions with an easy-to-use online application form.",
                "📅 **Deadline Alerts**: Automated notifications to parents and students about admission deadlines.",
                "🔒 **Secure Document Handling**: Digitally upload, verify, and store admission documents.",
                "📈 **Analytics for Admissions**: Get insights into admission trends and predict future demands.",
                "📂 **Batch Creation Made Easy**: Automatically assign students to specific batches and sections.",
                "📤 **Automated Offer Letters**: Generate and send digital offer letters with a single click.",
                "📧 **Communication Simplified**: Integrated email and SMS for updates.",
                "📜 **Real-Time Application Status**: Allow parents to track application status online.",
                "🏫 **Customizable Admission Rules**: Configure rules and quotas for different student categories.",
                "🛠️ **Data Validation Tools**: Ensure accuracy and completeness of submitted data."
            ],
            "Attendance Tracking": [
                "✅ **Smart Attendance Systems**: Use RFID or biometric devices for instant recording.",
                "📱 **Real-Time Parent Notifications**: Alert parents about attendance status via SMS or app.",
                "📊 **Attendance Analytics**: Identify trends and problem areas with visual dashboards.",
                "🗓️ **Customizable Policies**: Define unique attendance rules for different classes or groups.",
                "📖 **Integrated with Timetables**: Automatically sync with class schedules.",
                "🌐 **Cloud-Based Access**: View attendance data anytime, anywhere.",
                "⏰ **Automated Daily Reports**: Receive daily attendance summaries via email.",
                "🖥️ **Teacher-Friendly Interfaces**: Simplify attendance marking with intuitive portals.",
                "📆 **Monthly Summary Generation**: Generate detailed monthly reports for admin review.",
                "🎯 **Focus on At-Risk Students**: Identify and address frequent absenteeism early."
            ],
            "Exam Scheduling and Results": [
                "📆 **Dynamic Scheduling**: Automatically create exam schedules based on available resources.",
                "📜 **Customizable Exam Formats**: Support multiple formats like MCQs, essays, and practicals.",
                "📂 **Online Exam Management**: Conduct exams securely through an integrated online portal.",
                "📈 **Performance Analytics**: Provide insights into class-wide and individual performance.",
                "📋 **Result Publication**: Share results instantly with students and parents.",
                "📤 **Automated Grade Calculation**: Reduce errors by auto-calculating grades.",
                "🖥️ **Teacher Feedback Integration**: Allow teachers to add personalized feedback for each student.",
                "🎓 **Report Card Customization**: Generate beautifully designed report cards.",
                "📧 **Digital Report Sharing**: Email results directly to parents.",
                "🔍 **Trend Analysis**: Compare performance across terms and years."
            ],
            "Library Management": [
                "📚 **Easy Book Tracking**: Monitor book check-ins and check-outs in real time.",
                "🔍 **Advanced Search Tools**: Help students and staff quickly locate books.",
                "📤 **Automated Due Notifications**: Notify users about due dates via email or SMS.",
                "📖 **Digital Catalog Management**: Maintain an up-to-date online book catalog.",
                "📊 **Usage Analytics**: Track the popularity of books and subjects.",
                "🗂️ **Member Management**: Manage student and staff memberships efficiently.",
                "📜 **Fine Calculation Tools**: Automatically calculate and track late return fines.",
                "🌐 **Remote Book Requests**: Allow students to request books online.",
                "📅 **Reservation System**: Enable users to reserve books in advance.",
                "📦 **Stock Audits Made Easy**: Conduct annual audits with ease."
            ],
            "Fee Management": [
                "💰 **Streamlined Fee Collection**: Simplify fee payments with integrated online gateways.",
                "📄 **Customizable Fee Structures**: Define unique fee rules for different student groups.",
                "📤 **Automated Receipts**: Generate and send digital payment receipts.",
                "📊 **Fee Analytics**: Monitor collection trends and overdue payments.",
                "📈 **Multi-Year Planning**: Plan finances for upcoming academic years.",
                "📅 **Installment Payment Options**: Allow parents to pay in easy installments.",
                "📂 **Scholarship Integration**: Track and apply scholarships and concessions.",
                "🔒 **Secure Transactions**: Ensure data safety with encryption.",
                "📜 **Comprehensive Reports**: Generate detailed fee summaries.",
                "🌐 **Cloud-Based Accessibility**: Access data anytime, anywhere."
            ],
        },
    },
  college: {
    name: "College ERP",
    description: "Advanced ERP modules to streamline academic and administrative processes.",
    keyFeatures: [
        "Support for multi-department and large-scale operations.",
        "Integrated tools for research and project management.",
        "Placement management and alumni networking.",
    ],
    subcategories: {
        "Placement and Internship Tracking": [
            "📑 **Real-Time Placement Stats**: Monitor placement progress with live updates to keep students and faculty informed.",
            "🗓️ **Event Scheduling**: Plan and execute recruitment drives, webinars, and placement events effortlessly.",
            "📊 **Performance Reports**: Generate detailed reports on student preparation, test scores, and interview performance.",
            "📤 **Resume Builder**: Provide tools for students to create and refine professional, industry-standard resumes.",
            "📧 **Employer Communication**: Facilitate seamless communication with recruiters through email templates and notifications.",
            "📈 **Trend Analysis**: Analyze hiring patterns, preferred roles, and industry demands to prepare students effectively.",
            "📚 **Internship Tracking**: Track student internships, monitor feedback from companies, and ensure academic credit allocation.",
            "🎯 **Customizable Job Portals**: Create a job board exclusive to the college with role filtering and application tracking.",
            "🏫 **Alumni Network Support**: Strengthen placement opportunities by connecting current students with successful alumni.",
            "🔍 **Role and Skill Matching**: Use AI to match students' skills and preferences with suitable roles automatically.",
        ],
        "Course and Curriculum Management": [
            "📖 **Dynamic Curriculum Updates**: Easily modify and update course content to stay relevant with industry standards.",
            "🔄 **Automated Timetables**: Generate efficient schedules considering faculty and resource availability.",
            "📊 **Credit and GPA Tracking**: Automatically calculate student GPAs and manage course credits.",
            "🌐 **Online Course Enrollment**: Enable students to register for courses online with real-time availability.",
            "📝 **Syllabus Management**: Manage and distribute course syllabi digitally to students and faculty.",
            "🎯 **Outcome-Based Education (OBE)**: Align courses with learning outcomes and generate reports for accreditations.",
            "📚 **Resource Allocation**: Optimize classroom, lab, and faculty allocations for different courses.",
            "📈 **Performance Insights**: Use analytics to evaluate course effectiveness and student engagement.",
            "🔗 **Integration with Learning Management Systems**: Sync seamlessly with Moodle, Canvas, or custom LMS platforms.",
            "💼 **Capstone Project Management**: Monitor student progress on final-year projects and provide feedback.",
        ],
        "Library and Resource Management": [
            "📚 **Digital Cataloging**: Access a complete digital catalog of all library resources with search and filter options.",
            "📤 **Online Book Issuance**: Allow students to borrow books online and check due dates easily.",
            "🔄 **Return and Renewal Reminders**: Send automated alerts for due dates, renewals, and overdue fines.",
            "📊 **Usage Analytics**: Analyze which resources are most utilized to improve procurement decisions.",
            "🔒 **Access Control**: Limit access to premium resources based on user roles (students, faculty, researchers).",
            "🎯 **Interlibrary Loan Requests**: Facilitate book requests between libraries within the institution or network.",
            "📖 **E-Resource Management**: Manage subscriptions to journals, e-books, and digital libraries.",
            "🖥️ **Reading Room Booking**: Allow students to reserve seats in reading rooms or study areas.",
            "📤 **Resource Recommendations**: Use AI to recommend relevant resources based on user behavior.",
            "🔗 **Integration with Course Modules**: Link library resources directly to relevant course materials.",
        ],
        "Hostel and Accommodation Management": [
            "🏢 **Room Allocation**: Simplify room assignments based on preferences, availability, and student type.",
            "📋 **Hostel Admission Tracking**: Manage applications, approvals, and check-ins seamlessly.",
            "🔄 **Visitor Logs**: Maintain digital visitor records for enhanced security.",
            "📊 **Facility Maintenance Requests**: Track and address maintenance issues with a ticketing system.",
            "🔒 **Access Control**: Implement biometric or card-based entry systems for hostels.",
            "📤 **Fee Payment Integration**: Link hostel fees with the overall ERP financial module.",
            "🛠️ **Asset Management**: Monitor and manage hostel inventory, furniture, and appliances.",
            "📧 **Notifications and Alerts**: Send notifications for curfews, hostel events, and policy updates.",
            "🎯 **Student Grievance Portal**: Address complaints related to hostel facilities promptly.",
            "📈 **Occupancy Insights**: Generate reports on hostel occupancy and predict future capacity needs.",
        ],
        "Fee Collection and Financial Aid": [
            "💳 **Multiple Payment Options**: Support online payments via credit cards, net banking, UPI, and more.",
            "📤 **Automated Fee Reminders**: Notify students and parents of due dates and pending fees automatically.",
            "📈 **Detailed Receipts**: Provide itemized receipts for transparency and record-keeping.",
            "🔄 **Refund Management**: Handle fee refunds and adjustments efficiently.",
            "📊 **Financial Aid Tracking**: Manage scholarships, grants, and financial assistance seamlessly.",
            "🎯 **Installment Plans**: Offer flexible payment options like EMIs for better accessibility.",
            "🔒 **Secure Transactions**: Ensure all financial data and transactions are encrypted and safe.",
            "📋 **Fee Policy Customization**: Customize fee structures for different departments or student categories.",
            "📊 **Income and Expense Reports**: Generate comprehensive financial reports for auditing.",
            "🔗 **Integration with Accounting Software**: Sync data with third-party accounting systems for ease.",
        ],
        "Alumni and Networking Portal": [
            "🏫 **Alumni Directory**: Maintain a comprehensive database of alumni with search options.",
            "📤 **Event Invitations**: Notify alumni about reunions, webinars, and mentoring events.",
            "🔗 **Career Guidance**: Connect alumni with students for career advice and mentorship.",
            "📊 **Donation Tracking**: Manage contributions and pledges made by alumni for institutional growth.",
            "🎯 **Networking Opportunities**: Facilitate professional connections among alumni.",
            "🔒 **Secure Profiles**: Ensure user data privacy and profile security.",
            "📚 **Resource Sharing**: Allow alumni to access certain library and research resources.",
            "📈 **Success Stories**: Highlight notable alumni achievements on the platform.",
            "📧 **Automated Communication**: Send newsletters and updates regularly.",
            "🛠️ **Customizable Portal Features**: Tailor portal features to meet alumni association needs.",
        ],
        "Research and Project Management": [
            "🔬 **Project Tracking**: Monitor student and faculty research projects from start to finish.",
            "📚 **Grant Management**: Keep track of research grants and their utilization.",
            "📊 **Research Analytics**: Provide insights on publication impact and citation metrics.",
            "🔗 **Collaboration Tools**: Facilitate collaboration between departments and external researchers.",
            "📤 **Repository Integration**: Store and retrieve research papers in a centralized database.",
            "🖥️ **Customizable Dashboards**: Offer dashboards to track research milestones.",
            "🔍 **Publication Tracking**: Monitor publications, patents, and conference presentations.",
            "📧 **Notifications for Deadlines**: Alert researchers about grant applications and paper submissions.",
            "🎯 **Ethics Review Management**: Streamline the ethics review process for research proposals.",
            "📈 **Long-Term Planning**: Help institutions identify research trends and prioritize funding.",
        ],
    },
},

  custom: {
        name: "Custom Software Development",
        description: "Tailored software solutions to meet unique organizational and business needs.",
        keyFeatures: [
            "Customizable dashboards and tools for better decision-making.",
            "Mobile, web, and desktop application support for comprehensive coverage.",
            "Flexible integration with existing systems for seamless operation.",
        ],
        subcategories: {
            "Android App Development": [
                "📱 **Custom User Interfaces**: Build Android apps with stunning and intuitive UI/UX tailored to your brand.",
                "⚡ **Optimized Performance**: Ensure fast and responsive apps that work seamlessly on all Android devices.",
                "🔄 **Offline Mode**: Enable app functionality without requiring an internet connection.",
                "📤 **Regular Updates**: Provide users with seamless updates to ensure the latest features and bug fixes.",
                "🔒 **Advanced Security**: Protect sensitive data with encryption, secure APIs, and authentication layers.",
                "🌐 **Cloud Synchronization**: Sync user data across devices via cloud services.",
                "📊 **Real-Time Analytics**: Gain insights into user behavior with integrated analytics tools.",
                "🎨 **Custom Branding**: Ensure that your app reflects your organization's identity.",
                "🚀 **Scalable Architecture**: Build apps that can grow as your user base increases.",
                "🔗 **Third-Party Integration**: Connect with APIs, payment gateways, and more."
            ],
            "Web Development": [
                "🌍 **Custom Websites**: Build dynamic, user-friendly websites tailored to your specific needs.",
                "⚡ **Lightning-Fast Loading**: Optimize for speed and performance to keep users engaged.",
                "🔄 **Responsive Design**: Ensure seamless usability across all devices, including mobile, tablet, and desktop.",
                "🔍 **SEO Optimization**: Improve your search engine rankings with integrated SEO tools.",
                "🔒 **Secure Platforms**: Protect your website with HTTPS, firewalls, and advanced authentication.",
                "🎨 **Creative UI/UX**: Design visually stunning interfaces to enhance user experience.",
                "📊 **Data Analytics**: Integrate tools like Google Analytics to monitor performance.",
                "🔗 **API Integration**: Seamlessly connect your website with third-party services.",
                "💼 **E-Commerce Ready**: Build scalable e-commerce platforms with payment gateways and cart functionality.",
                "🛠️ **Custom Features**: Add unique features like live chat, forums, and more."
            ],
            "Frontend Development": [
                "🎨 **Pixel-Perfect Designs**: Transform designs into fully functional interfaces.",
                "⚡ **Fast and Responsive UI**: Deliver seamless user experiences on all devices.",
                "📚 **Modern Frameworks**: Utilize React, Angular, or Vue.js for cutting-edge development.",
                "🔍 **SEO-Friendly Code**: Ensure optimized code for search engine visibility.",
                "🌐 **Cross-Browser Compatibility**: Make your application work flawlessly on all browsers.",
                "🔄 **Dynamic Content**: Use AJAX and APIs for real-time data updates.",
                "🎯 **Custom Animations**: Enhance engagement with interactive animations.",
                "📊 **Performance Optimization**: Reduce load times with optimized assets.",
                "🖥️ **Accessibility Standards**: Build user-friendly designs that meet accessibility guidelines.",
                "🔒 **Secure Frontend Code**: Protect against vulnerabilities like XSS."
            ],
            "Backend Development": [
                "🖥️ **Robust Server-Side Solutions**: Build scalable and efficient backend systems.",
                "🔄 **Data Management**: Implement databases for secure and efficient storage.",
                "🔍 **API Development**: Create RESTful APIs to integrate frontend and backend seamlessly.",
                "⚡ **High Performance**: Optimize servers to handle millions of requests per second.",
                "🔒 **Security Layers**: Implement authentication, encryption, and tokenization.",
                "📊 **Data Analytics and Reporting**: Generate reports with powerful backend tools.",
                "📤 **Scalable Architecture**: Build systems that grow with your user base.",
                "🎯 **Error Handling**: Ensure robust error detection and recovery mechanisms.",
                "📦 **Microservices Architecture**: Modularize applications for flexibility and scalability.",
                "🛠️ **Integration Ready**: Connect with external services and systems effortlessly."
            ],
            "iOS App Development": [
                "📱 **Custom UI for iOS**: Leverage iOS-specific features like gestures and animations.",
                "⚡ **Optimized Performance**: Build apps that run smoothly on all iOS devices.",
                "🔒 **Secure Apps**: Protect user data with Apple's security standards.",
                "📤 **App Store Submission**: Ensure compliance with Apple's guidelines for seamless submission.",
                "🎨 **Sleek Designs**: Build visually appealing apps with iOS design principles.",
                "🔄 **Offline Features**: Enable offline capabilities for continuous functionality.",
                "🌐 **Cloud Integration**: Sync data across devices with iCloud or other services.",
                "📊 **Real-Time Analytics**: Monitor app performance and user behavior.",
                "🚀 **Future-Ready Apps**: Build apps compatible with upcoming iOS versions.",
                "🔗 **Integration with Apple Ecosystem**: Utilize features like Siri, Apple Pay, and HealthKit."
            ],
            "Tailored Solutions for Organizations": [
                "🏢 **Customized Features**: Build software with specific modules tailored to your organization’s needs.",
                "📈 **Business Process Automation**: Automate repetitive tasks for improved efficiency.",
                "🌐 **Cross-Platform Solutions**: Develop software that works on Windows, macOS, and Linux.",
                "🔗 **Third-Party Integration**: Connect your software to CRMs, ERPs, or other tools.",
                "📤 **Data Migration Support**: Ensure a smooth transition from old systems to new ones.",
                "🛠️ **Flexible Scalability**: Build solutions that grow as your business expands.",
                "🔍 **Custom Dashboards**: Create dashboards to track key metrics and KPIs.",
                "💼 **Industry-Specific Tools**: Develop software for healthcare, retail, manufacturing, and more.",
                "⚡ **High Performance**: Optimize for speed and reliability under heavy loads.",
                "🔒 **Enhanced Security**: Protect organizational data with robust encryption."
            ],
        },
    },
};


// DOM Elements
const mainHeading = document.getElementById("main-heading");
const mainContent = document.getElementById("main-content");
const subcategoryList = document.getElementById("subcategory-list");
const detailedContent = document.getElementById("detailed-content");
const categoryElements = document.querySelectorAll(".category");

// Attach event listeners to main categories
categoryElements.forEach((categoryEl) => {
    categoryEl.addEventListener("click", () => {
        const categoryKey = categoryEl.dataset.category;
        const categoryData = categories[categoryKey];

        // Update main heading and content
        mainHeading.textContent = categoryData.name;
        mainContent.innerHTML = `
            <p>${categoryData.description}</p>
            <ul>${categoryData.keyFeatures
                .map((feature) => `<li>${feature}</li>`)
                .join("")}</ul>`;

        // Clear and populate subcategories
        subcategoryList.innerHTML = "";
        detailedContent.innerHTML = ""; // Clear detailed content
        Object.keys(categoryData.subcategories).forEach((subcategory) => {
            const li = document.createElement("li");
            li.textContent = subcategory;
            li.className = "subcategory";
            li.addEventListener("click", () => {
                const points = categoryData.subcategories[subcategory];
                mainHeading.textContent = subcategory;
                detailedContent.innerHTML = `<ul>${points
                    .map((point) => `<li>${point}</li>`)
                    .join("")}</ul>`;
            });
            subcategoryList.appendChild(li);
        });
    });
});

</script>

</body>
</html>
