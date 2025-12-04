<%@ Page Language="C#" AutoEventWireup="true" Codefile="AboutUs.aspx.cs" Inherits="AboutUs" %>

<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="utf-8"><title>About Us</title>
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
        <link rel="stylesheet" href="lib/animate/animate.min.css"/>
        <link href="lib2/lightbox/css/lightbox.min.css" rel="stylesheet">
        <link href="lib2/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">


        <!-- Customized Bootstrap Stylesheet -->
        <link href="css2/bootstrap.min.css" rel="stylesheet">

        <!-- Template Stylesheet -->
        <link href="css2/style.css" rel="stylesheet">
        

        <style>
            .logo {
    background: linear-gradient(45deg, #ff7e5f, #feb47b);
    padding: 10px 15px;
    border-radius: 8px;
}
.project-item {
    position: relative;
    overflow: hidden;
    border-radius: 10px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
}

.project-link {
    display: block;
    position: relative;
    text-decoration: none;
}

.project-img {
    position: relative;
    overflow: hidden;
    width: 100%;
    height: 200px; /* Fixed height */
}

.project-img img {
    width: 100%;
    height: 100%;
    object-fit: cover; /* Ensures images fill the space while maintaining aspect ratio */
    transition: transform 0.3s ease;
}

.project-img:hover img {
    transform: scale(1.1);
}

.overlay {
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: rgba(0, 123, 255, 0.8);
    color: #fff;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 1.2rem;
    font-weight: bold;
    transition: all 0.3s ease;
    text-transform: uppercase;
    letter-spacing: 1px;
}

.project-img:hover .overlay {
    left: 0;
}

.project-title {
    background-color: #f8f9fa;
    border-top: 1px solid #ddd;
    border-radius: 0 0 10px 10px;
    text-align: center;
}

.project-title h4 {
    color: #333;
    font-size: 1.25rem;
}

.project-title p {
    color: #555;
    font-size: 0.95rem;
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
                <h4 class="text-white display-4 mb-4 wow fadeInDown" data-wow-delay="0.1s">About Us</h4>
                    
            </div>
        </div>
        <!-- Header End -->
         <!-- About Start -->
    <div class="container-xxl py-5">
        <div class="container">
            <div class="row g-4 align-items-end mb-4">
                <div class="col-lg-6 wow fadeInUp" data-wow-delay="0.1s">
                    <img class="img-fluid rounded" src="img/about.png">
                </div>
                <div class="col-lg-6 wow fadeInUp" data-wow-delay="0.3s">
                    <p class="d-inline-block border rounded text-primary fw-semi-bold py-1 px-3">About Us</p>
                    <h1 class="display-5 mb-4">We Help Our Clients To Grow Their Business</h1>
                    <p class="mb-4" style="font-family: 'Georgia', serif; font-style: italic; color: #333;">
    At <span style="font-weight: bold; color: #ff6347;">BNSL</span>, we specialize in creating custom software solutions that fuel your business growth. 
    Our team of experts crafts innovative, user-friendly software tailored to your needs, helping you stay ahead of the competition and achieve your goals with ease.
</p>

                    <div class="border rounded p-4">
                        <nav>
                            <div class="nav nav-tabs mb-3" id="nav-tab" role="tablist">
                                <button class="nav-link fw-semi-bold active" id="nav-story-tab" data-bs-toggle="tab"
                                    data-bs-target="#nav-story" type="button" role="tab" aria-controls="nav-story"
                                    aria-selected="true">Mission</button>
                                <button class="nav-link fw-semi-bold" id="nav-mission-tab" data-bs-toggle="tab"
                                    data-bs-target="#nav-mission" type="button" role="tab" aria-controls="nav-mission"
                                    aria-selected="false">Plan</button>
                                <button class="nav-link fw-semi-bold" id="nav-vision-tab" data-bs-toggle="tab"
                                    data-bs-target="#nav-vision" type="button" role="tab" aria-controls="nav-vision"
                                    aria-selected="false">Vision</button>
                            </div>
                        </nav>
                        <div class="tab-content" id="nav-tabContent">
                            <div class="tab-pane fade show active" id="nav-story" role="tabpanel"
                                aria-labelledby="nav-story-tab">
                                <p>We believe in the power of simplicity. Our mission is to make complex business processes more accessible and manageable. </p>
                                <p class="mb-0">Our ERP software is designed to be user-friendly and intuitive, ensuring that businesses can harness its full potential without unnecessary complexity.</p>
                            </div>
                            <div class="tab-pane fade" id="nav-mission" role="tabpanel"
                                aria-labelledby="nav-mission-tab">
                                <p>Developing ERP solutions that anticipate and address the evolving needs of modern businesses.</p>
                                <p class="mb-0">We strive to stay at the forefront of technology, delivering software that not only meets today's challenges but also prepares organizations for the opportunities of tomorrow</p>
                            </div>
                            <div class="tab-pane fade" id="nav-vision" role="tabpanel" aria-labelledby="nav-vision-tab">
                                <p>We strive to stay at the forefront of technology, delivering software that not only meets today's challenges but also prepares organizations for the opportunities of tomorrow</p>
                                <p class="mb-0"> Your feedback and success drive our continuous improvement.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>


            <div class="border rounded p-4 wow fadeInUp" data-wow-delay="0.1s">
                <div class="row g-4">
                    <div class="col-lg-4 wow fadeIn" data-wow-delay="0.1s">
                        <div class="h-100">
                            <div class="d-flex">
                                <div class="flex-shrink-0 btn-lg-square rounded-circle bg-primary">
                                   <i class="fa-solid fa-thumbs-up text-white"></i>
                                </div>
                                <div class="ps-3">
                                    <h4>Client-Centric Approach</h4>
                                    <span>Your vision, our priority, your success, our commitment.</span>
                                </div>
                                <div class="border-end d-none d-lg-block"></div>
                            </div>
                            <div class="border-bottom mt-4 d-block d-lg-none"></div>
                        </div>
                    </div>
                    <div class="col-lg-4 wow fadeIn" data-wow-delay="0.3s">
                        <div class="h-100">
                            <div class="d-flex">
                                <div class="flex-shrink-0 btn-lg-square rounded-circle bg-primary">
                                    <i class="fa fa-users text-white"></i>
                                </div>
                                <div class="ps-3">
                                    <h4>Dedicated Team</h4>
                                    <span>Experts committed to delivering tailor-made solutions.</span>
                                </div>
                                <div class="border-end d-none d-lg-block"></div>
                            </div>
                            <div class="border-bottom mt-4 d-block d-lg-none"></div>
                        </div>
                    </div>
                    <div class="col-lg-4 wow fadeIn" data-wow-delay="0.5s">
                        <div class="h-100">
                            <div class="d-flex">
                                <div class="flex-shrink-0 btn-lg-square rounded-circle bg-primary">
                                    <i class="fa-solid fa-rocket text-white"></i>
                                </div>
                                <div class="ps-3">
                                    <h4>Innovative Solutions:</h4>
                                    <span>Empowering businesses with cutting-edge software tailored to their goals.</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- About End -->

       <!-- About Start -->
<div class="container-fluid bg-light about py-5">
    <div class="container py-5">
        <div class="row g-5">
            <div class="col-xl-6 wow fadeInLeft" data-wow-delay="0.2s">
                <div class="about-item-content bg-white rounded p-5 h-100">
                    <h4 class="text-primary">About Bharti Next Gen Software Limited</h4>
                    <h1 class="display-4 mb-4">Innovative Solutions for Education and Beyond</h1>
                    <p>At Bharti Next Gen Software Limited, we specialize in creating state-of-the-art ERP solutions tailored for schools and colleges, streamlining administrative and academic processes for better efficiency and effectiveness.</p>
                    <p>Our expertise also extends to custom software development, providing businesses with scalable, secure, and user-friendly solutions designed to meet their unique needs.</p>
                    <p class="text-dark"><i class="fa fa-check text-primary me-3"></i>Comprehensive ERP solutions for educational institutions.</p>
                    <p class="text-dark"><i class="fa fa-check text-primary me-3"></i>Custom software tailored to your business requirements.</p>
                    <p class="text-dark mb-4"><i class="fa fa-check text-primary me-3"></i>Dedicated support and seamless integration.</p>
                    <a class="btn btn-primary rounded-pill py-3 px-5" href="#">Learn More</a>
                </div>
            </div>
            <div class="col-xl-6 wow fadeInRight" data-wow-delay="0.2s">
                <div class="bg-white rounded p-5 h-100">
                    <div class="row g-4 justify-content-center">
                        <div class="col-12">
                            <div class="rounded bg-light">
                                <img src="https://static.vecteezy.com/system/resources/thumbnails/007/692/124/small/people-concept-illustration-of-our-team-management-about-us-for-graphic-and-web-design-business-presentation-and-marketing-material-vector.jpg" class="img-fluid rounded w-100" alt="About Bharti Next Gen Software Limited">
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <div class="counter-item bg-light rounded p-3 h-100">
                                <div class="counter-counting">
                                    <span class="text-primary fs-2 fw-bold" data-toggle="counter-up">150</span>
                                    <span class="h1 fw-bold text-primary">+</span>
                                </div>
                                <h4 class="mb-0 text-dark">ERP Solutions Delivered</h4>
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <div class="counter-item bg-light rounded p-3 h-100">
                                <div class="counter-counting">
                                    <span class="text-primary fs-2 fw-bold" data-toggle="counter-up">50</span>
                                    <span class="h1 fw-bold text-primary">+</span>
                                </div>
                                <h4 class="mb-0 text-dark">Custom Projects Completed</h4>
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <div class="counter-item bg-light rounded p-3 h-100">
                                <div class="counter-counting">
                                    <span class="text-primary fs-2 fw-bold" data-toggle="counter-up">200</span>
                                    <span class="h1 fw-bold text-primary">+</span>
                                </div>
                                <h4 class="mb-0 text-dark">Satisfied Clients</h4>
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <div class="counter-item bg-light rounded p-3 h-100">
                                <div class="counter-counting">
                                    <span class="text-primary fs-2 fw-bold" data-toggle="counter-up">300</span>
                                    <span class="h1 fw-bold text-primary">+</span>
                                </div>
                                <h4 class="mb-0 text-dark">Team Members</h4>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- About End -->

       <!-- FAQs Start -->
<div class="container-fluid faq-section bg-light pb-5">
    <div class="container pb-5">
        <div class="row g-5 align-items-center">
            <div class="col-xl-6 wow fadeInLeft" data-wow-delay="0.2s">
                <div class="h-100">
                    <div class="mb-5">
                        <h4 class="text-primary">Some Important FAQ's</h4>
                        <h1 class="display-4 mb-0">Common Frequently Asked Questions</h1>
                    </div>
                    <div class="accordion" id="accordionExample">
                        <div class="accordion-item">
                            <h2 class="accordion-header" id="headingOne">
                                <button class="accordion-button border-0" type="button" data-bs-toggle="collapse" data-bs-target="#collapseOne" aria-expanded="true" aria-controls="collapseOne">
                                    Q: What services does BNSL provide?
                                </button>
                            </h2>
                            <div id="collapseOne" class="accordion-collapse collapse show active" aria-labelledby="headingOne" data-bs-parent="#accordionExample">
                                <div class="accordion-body rounded">
                                    A: BNSL specializes in developing ERP solutions for schools and colleges to streamline operations and improve efficiency. We also provide custom software development services tailored to meet your unique business needs.
                                </div>
                            </div>
                        </div>
                        <div class="accordion-item">
                            <h2 class="accordion-header" id="headingTwo">
                                <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseTwo" aria-expanded="false" aria-controls="collapseTwo">
                                    Q: What industries does BNSL cater to?
                                </button>
                            </h2>
                            <div id="collapseTwo" class="accordion-collapse collapse" aria-labelledby="headingTwo" data-bs-parent="#accordionExample">
                                <div class="accordion-body">
                                    A: Our primary focus is on the education sector, specifically schools and colleges. However, our custom software solutions cater to a variety of industries, including healthcare, retail, and manufacturing.
                                </div>
                            </div>
                        </div>
                        <div class="accordion-item">
                            <h2 class="accordion-header" id="headingThree">
                                <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseThree" aria-expanded="false" aria-controls="collapseThree">
                                    Q: How long does it take to develop an ERP system?
                                </button>
                            </h2>
                            <div id="collapseThree" class="accordion-collapse collapse" aria-labelledby="headingThree" data-bs-parent="#accordionExample">
                                <div class="accordion-body">
                                    A: The timeline depends on the complexity and scope of the project. Typically, a standard ERP system can be developed and implemented within 3 to 6 months. Customization may extend the timeline slightly.
                                </div>
                            </div>
                        </div>
                        <div class="accordion-item">
                            <h2 class="accordion-header" id="headingFour">
                                <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseFour" aria-expanded="false" aria-controls="collapseFour">
                                    Q: Do you offer support after deployment?
                                </button>
                            </h2>
                            <div id="collapseFour" class="accordion-collapse collapse" aria-labelledby="headingFour" data-bs-parent="#accordionExample">
                                <div class="accordion-body">
                                    A: Yes, we offer comprehensive post-deployment support and maintenance to ensure the smooth operation of your software. Our team is always available to assist with updates, troubleshooting, and enhancements.
                                </div>
                            </div>
                        </div>
                        <div class="accordion-item">
                            <h2 class="accordion-header" id="headingFive">
                                <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseFive" aria-expanded="false" aria-controls="collapseFive">
                                    Q: Can BNSL integrate existing systems with the ERP?
                                </button>
                            </h2>
                            <div id="collapseFive" class="accordion-collapse collapse" aria-labelledby="headingFive" data-bs-parent="#accordionExample">
                                <div class="accordion-body">
                                    A: Absolutely! Our ERP solutions are designed to integrate seamlessly with your existing systems to ensure a smooth transition and enhanced functionality.
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-xl-6 wow fadeInRight" data-wow-delay="0.4s">
                <img src="https://img.freepik.com/free-vector/tiny-business-people-with-giant-faq-letters-gadget-users-searching-instructions-useful-information-flat-vector-illustration-customer-support-solution-concept-banner-landing-web-page_74855-23409.jpg" class="img-fluid w-100" alt="FAQs">
            </div>
        </div>
    </div>
</div>
<!-- FAQs End -->


<!-- Projects Start -->
<div class="container-fluid projects py-5">
    <div class="container py-5">
        <div class="text-center mx-auto pb-5 wow fadeInUp" data-wow-delay="0.2s" style="max-width: 800px;">
            <h4 class="text-primary">Our Projects</h4>
            <h1 class="display-4 mb-4">Showcasing Our Successful Projects</h1>
            <p class="mb-0">
                Discover some of the innovative projects we have successfully completed. Each project reflects our commitment to quality, precision, and client satisfaction.
            </p>
        </div>
        <div class="row g-4">
            <!-- Project 1 -->
            <div class="col-md-6 col-lg-6 col-xl-3 wow fadeInUp" data-wow-delay="0.2s">
                <div class="project-item">
                    <a href="https://example.com/school-erp" target="_blank" class="project-link">
                        <div class="project-img">
                            <img src="https://img.freepik.com/premium-vector/project-management-marketing-analysis-development-online-successful-strategy-motivation_501813-2156.jpg?semt=ais_hybrid" class="img-fluid" alt="School ERP System">
                            <div class="overlay">
                                <span>Visit Project</span>
                            </div>
                        </div>
                    </a>
                    <div class="project-title p-4">
                        <h4 class="mb-0">School ERP System</h4>
                        <p class="mb-0">Streamlining operations for educational institutions with advanced management tools.</p>
                    </div>
                </div>
            </div>
            <!-- Project 2 -->
            <div class="col-md-6 col-lg-6 col-xl-3 wow fadeInUp" data-wow-delay="0.4s">
                <div class="project-item">
                    <a href="https://example.com/e-commerce" target="_blank" class="project-link">
                        <div class="project-img">
                            <img src="https://img.freepik.com/premium-vector/e-commerce-development_501813-1912.jpg?semt=ais_hybrid" class="img-fluid" alt="E-Commerce Platform">
                            <div class="overlay">
                                <span>Visit Project</span>
                            </div>
                        </div>
                    </a>
                    <div class="project-title p-4">
                        <h4 class="mb-0">E-Commerce Platform</h4>
                        <p class="mb-0">A user-friendly platform for seamless online shopping and transactions.</p>
                    </div>
                </div>
            </div>
            <!-- Project 3 -->
            <div class="col-md-6 col-lg-6 col-xl-3 wow fadeInUp" data-wow-delay="0.6s">
                <div class="project-item">
                    <a href="https://example.com/healthcare-app" target="_blank" class="project-link">
                        <div class="project-img">
                            <img src="https://img.freepik.com/free-vector/healthcare-app-design_52683-36271.jpg" class="img-fluid" alt="Healthcare App">
                            <div class="overlay">
                                <span>Visit Project</span>
                            </div>
                        </div>
                    </a>
                    <div class="project-title p-4">
                        <h4 class="mb-0">Healthcare App</h4>
                        <p class="mb-0">Connecting patients and healthcare providers with advanced features.</p>
                    </div>
                </div>
            </div>
            <!-- Project 4 -->
            <div class="col-md-6 col-lg-6 col-xl-3 wow fadeInUp" data-wow-delay="0.8s">
                <div class="project-item">
                    <a href="https://example.com/financial-management" target="_blank" class="project-link">
                        <div class="project-img">
                            <img src="https://img.freepik.com/premium-vector/financial-analysis-software-concept_501813-2037.jpg?semt=ais_hybrid" class="img-fluid" alt="Financial Management Software">
                            <div class="overlay">
                                <span>Visit Project</span>
                            </div>
                        </div>
                    </a>
                    <div class="project-title p-4">
                        <h4 class="mb-0">Financial Management Software</h4>
                        <p class="mb-0">Empowering businesses with real-time financial insights and tools.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- Projects End -->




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
        </form>
    </body>

</html>