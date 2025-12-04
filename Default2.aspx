<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default2.aspx.cs" Inherits="Default2" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Form and Reviews</title>
    
  

 

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&family=Raleway:wght@400;600;700&display=swap" rel="stylesheet">


<style >

    body {
        background-color: #6f42c1;
        color: #ffffff;
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
    }

.content-wrapper {
  display: flex;
  flex-wrap: wrap;
  gap: 20px;
  justify-content: center;
  align-items: flex-start;
  min-width: 1400px; /* Your updated minimum width */
  margin: 20px auto;
}

/* Shared Styling for Contact Form & Review Section */
.contact-form,
.review-section {
  background: #ffffff;
  border-radius: 15px;
  box-shadow: 0 8px 30px rgba(0, 0, 0, 0.1);
  padding: 30px;
  width: 700px; /* Your updated minimum width */
  height: 600px;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  position: relative;
}

/* Contact Form */
.contact-form {
        background-color: #ffffff;
        padding: 30px;
        border-radius: 20px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
        color: #333333;
    }

    .btn-submit {
        background-color: #6f42c1;
        color: #ffffff;
        font-size: 1rem;
        font-weight: bold;
        padding: 10px 20px;
        border: none;
        border-radius: 8px;
        transition: background-color 0.3s ease;
    }

    .btn-submit:hover {
        background-color: #5a34a8;
    }

    .review-section {
        display: flex;
        flex-direction: column;
        justify-content: space-between;
    }

    h2.form-title {
        font-size: 1.8rem;
        font-weight: bold;
        color: #6f42c1;
        text-align: center;
        margin-bottom: 20px;
    }



/* Styling for the review container */
.review-content {
        font-size: 1rem;
        color: #333333;
        position: relative;
        margin-bottom: 20px;
    }

    .review-content p {
        margin-bottom: 0;
    }

    .review-content::before,
    .review-content::after {
        content: "“";
        font-size: 4rem;
        color: #6f42c1;
        position: absolute;
    }

    .review-content::before {
        left: -10px;
        top: -20px;
    }

    .review-content::after {
        right: -10px;
        bottom: -20px;
        transform: rotate(180deg);
    }

    .review-content p {
        margin-bottom: 10px;
    }

    .review-profile {
        display: flex;
        flex-direction: column;
        align-items: flex-start;
        margin-top: 10px;
        gap: 5px;
    }

    .review-profile img {
        width: 60px;
        height: 60px;
        border-radius: 50%;
    }

    .review-author {
        font-weight: bold;
        font-size: 0.9rem;
        color: #6f42c1;
    }

    .review-role {
        font-size: 0.8rem;
        color: #999999;
    }

    .arrow-buttons {
        position: absolute;
        left: 20px;
        bottom: 20px;
        display: flex;
        gap: 10px;
    }

    .arrow-buttons button {
        background-color: #6f42c1;
        color: #ffffff;
        border: none;
        padding: 10px 15px;
        border-radius: 5px;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    .arrow-buttons button:hover {
        background-color: #5a34a8;
    }
/* Keyframes for Animation */
@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* Responsiveness */

/* For Screens <= 1200px */
@media (max-width: 1200px) {
  .content-wrapper {
    flex-wrap: wrap;
    min-width: unset;
  }

  .contact-form,
  .review-section {
    width: 600px;
    height: auto; /* Allow height to adjust based on content */
  }
}

/* For Screens <= 992px */
@media (max-width: 992px) {
  .contact-form,
  .review-section {
    width: 500px;
  }
}

/* For Screens <= 768px */
@media (max-width: 768px) {
  .content-wrapper {
    flex-direction: column;
    align-items: center;
  }

  .contact-form,
  .review-section {
    width: 100%;
    height: auto;
    padding: 20px;
  }
}

/* For Screens <= 576px */
@media (max-width: 576px) {
  .review-container p {
    font-size: 14px;
  }

  .arrow-button {
    font-size: 14px;
    padding: 8px;
  }
}
.review-container {
    position: relative;
    transition: opacity 0.3s ease-in-out, transform 0.3s ease-in-out;
    opacity: 1;
}

.review-container.fade-out {
    opacity: 0;
    transform: translateX(-20px); /* Optional sliding effect */
}

.review-container.fade-in {
    opacity: 1;
    transform: translateX(0);
}

.review-content, .review-profile {
    text-align: center;
    margin: 10px;
}

.arrow-buttons .arrow-button {
    margin: 5px;
    cursor: pointer;
}





/* BLOGSSSS */

     body {
            font-family: 'Roboto', sans-serif;
            background-color: #f0f4f8;
            color: #333;
            margin: 0;
            padding: 0;
        }

       .container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 40px 20px;
}

h2 {
    font-family: 'Raleway', sans-serif;
    font-weight: 700;
    color: #333;
    font-size: 2.5rem;
    letter-spacing: 1px;
    margin-bottom: 40px;
    text-align: center;
}

/* Blog Cards */
.blog-card {
    background-color: #fff;
    padding: 20px;
    border-radius: 15px;
    box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1);
    transition: transform 0.3s ease-in-out, box-shadow 0.3s ease-in-out;
    overflow: hidden;
}

.blog-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
}

.blog-image img {
    width: 100%;
    height: 250px;
    object-fit: cover;
    border-radius: 10px;
    transition: transform 0.5s ease-in-out;
}

.blog-card:hover .blog-image img {
    transform: scale(1.1);
}

.blog-content {
    padding: 15px 0;
}

.blog-content h5 {
    font-size: 1.6rem;
    font-weight: 600;
    color: #333;
    margin-bottom: 10px;
    transition: color 0.3s;
}

.blog-content p {
    font-size: 1rem;
    color: #666;
    line-height: 1.6;
    margin-bottom: 15px;
}

.blog-content small {
    font-size: 0.9rem;
    color: #aaa;
}

/* Carousel Controls */
.carousel-controls {
    display: flex;
    justify-content: center;
    align-items: center;
    margin-top: 30px;
}

.carousel-control-left,
.carousel-control-right {
    background: none;
    border: none;
    font-size: 2.5rem;
    color: #333;
    margin: 0 15px;
    cursor: pointer;
    transition: color 0.3s ease, transform 0.3s ease;
}

.carousel-control-left:hover,
.carousel-control-right:hover {
    color: #007bff;
    transform: scale(1.1);
}

.carousel-control-left i,
.carousel-control-right i {
    font-size: 2rem;
}

/* Categories Buttons */
.categories {
    text-align: center;
    margin-bottom: 40px;
}

.categories button {
    background-color: #f8f9fa;
    border: 2px solid #ddd;
    border-radius: 30px;
    padding: 10px 25px;
    font-size: 1rem;
    color: #333;
    cursor: pointer;
    margin: 0 8px;
    transition: all 0.3s ease;
}

.categories button:hover {
    background-color: #007bff;
    color: #fff;
    border-color: #007bff;
}

.categories button.active {
    background-color: #007bff;
    color: #fff;
    border-color: #007bff;
}

/* Carousel Inner */
.carousel-inner {
    margin: 30px 0;
}

/* Notification Box */
.notification-box {
    position: fixed;
    top: 20px;
    right: 20px;
    background-color: #28a745;
    color: #fff;
    border-radius: 10px;
    padding: 20px;
    max-width: 300px;
    font-size: 1rem;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
    animation: slideIn 0.5s ease-out, fadeOut 3s 3s ease-out forwards;
    z-index: 1000;
}

.notification-box .close-btn {
    position: absolute;
    top: 10px;
    right: 10px;
    background: transparent;
    border: none;
    font-size: 1.2rem;
    color: #fff;
    cursor: pointer;
    transition: transform 0.3s ease;
}

.notification-box .close-btn:hover {
    transform: scale(1.2);
}

@keyframes slideIn {
    from {
        transform: translateX(100%);
    }
    to {
        transform: translateX(0);
    }
}

@keyframes fadeOut {
    to {
        opacity: 0;
        transform: translateX(100%);
    }
}

/* Line Animation */
.line-box {
    position: relative;
    width: 300px;
    height: 300px;
    margin: 50px auto;
    border: 2px solid transparent;
    animation: drawBox 4s linear infinite;
}

@keyframes drawBox {
    0% {
        border-top: 2px solid #007bff;
    }
    25% {
        border-right: 2px solid #007bff;
    }
    50% {
        border-bottom: 2px solid #007bff;
    }
    100% {
        border-left: 2px solid #007bff;
    }
}

/* Responsive Design */
@media (max-width: 767px) {
    h2 {
        font-size: 2rem;
    }

    .carousel-item {
        text-align: center;
    }

    .blog-card {
        margin-bottom: 20px;
    }

    .carousel-control-left,
    .carousel-control-right {
        font-size: 1.5rem;
        margin: 0 10px;
    }
}


    </style>

</head>
<body>
   <form id="form1" runat="server" class="needs-validation" novalidate>
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
  <div class="content-wrapper">
        <asp:UpdatePanel ID="updatePanel2" runat="server">
        <ContentTemplate>
            <div class="main-container">
                <!-- Contact Form -->
                
                <div class="contact-form" >
                    <h2 class="form-title">Let’s build something great together.</h2>
                    <div class="row">
                        <div class="col-md-6">
                            <label for="txtFirstName" class="form-label">First Name</label>
                            <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" placeholder="Enter first name" required></asp:TextBox>
                        </div>
                        <div class="col-md-6">
                            <label for="txtLastName" class="form-label">Last Name</label>
                            <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" placeholder="Enter last name" required></asp:TextBox>
                        </div>
                    </div>
                    <div class="form-group mt-3">
                        <label for="txtCompany" class="form-label">Company Name (optional)</label>
                        <asp:TextBox ID="txtCompany" runat="server" CssClass="form-control" placeholder="Enter company name"></asp:TextBox>
                    </div>
                    <div class="row mt-3">
                        <div class="col-md-6">
                            <label for="txtEmail" class="form-label">Work Email</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter email" required></asp:TextBox>
                        </div>
                        <div class="col-md-6">
                            <label for="txtPhone" class="form-label">Phone Number</label>
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Enter phone number" required></asp:TextBox>
                        </div>
                    </div>
                    <div class="form-group mt-3">
                        <label for="txtMessage" class="form-label">Tell us about your project (optional)</label>
                        <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control form-textarea" TextMode="MultiLine" placeholder="Enter message"></asp:TextBox>
                    </div>
                    <div class="text-center mt-4">
                        <asp:Button ID="btnSubmit" runat="server" Text="Send Request" CssClass="btn btn-submit" OnClick="btnSubmit_Click" />
                    </div>
                </div>
                 
                   
                   

            </div>
       </ContentTemplate>
    </asp:UpdatePanel>

    <!-- Review Section -->
    <asp:Panel ID="reviewSection" runat="server" CssClass="review-section">
        <asp:Panel ID="reviewContent" runat="server" CssClass="review-container">
            <!-- Review content will be dynamically updated -->
        </asp:Panel>
        <div class="arrow-buttons">
            <asp:Button ID="btnPrev" runat="server" Text="←" OnClientClick="prevReview(); return false;" CssClass="arrow-button" />
            <asp:Button ID="btnNext" runat="server" Text="→" OnClientClick="nextReview(); return false;" CssClass="arrow-button" />
        </div>
    </asp:Panel>
    </div>





<asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
    <ContentTemplate>
  <div class="container">
            <h2>Browse our latest blog articles</h2>

            <!-- Blog Categories -->
            <div class="categories">
                <asp:Button ID="btnAll" runat="server" Text="All" CssClass="active" OnClick="FilterBlogs" CommandArgument="All" UseSubmitBehavior="false"/>
                <asp:Button ID="btnPodcasts" runat="server" Text="Podcasts and Interviews" OnClick="FilterBlogs" CommandArgument="Podcasts" UseSubmitBehavior="false"/>
                <asp:Button ID="btnAchievements" runat="server" Text="Achievements" OnClick="FilterBlogs" CommandArgument="Achievements" UseSubmitBehavior="false"/>
                <asp:Button ID="btnInsights" runat="server" Text="Insights" OnClick="FilterBlogs" CommandArgument="Insights" UseSubmitBehavior="false"/>
            </div>

            <!-- Carousel -->
            <div id="blogCarousel" class="carousel slide" data-bs-ride="carousel">
                <div class="carousel-inner">
                    <asp:Repeater ID="RepeaterBlogs" runat="server">
                        <ItemTemplate>
                            <div class="carousel-item <%# Container.ItemIndex == 0 ? "active" : "" %>">
                                <div class="row">
                                    <asp:Repeater ID="NestedRepeater" runat="server" DataSource='<%# Container.DataItem %>'>
                                        <ItemTemplate>
                                            <div class="col-md-4 col-sm-6 col-12">
                                                <div class="blog-card">
                                                    <div class="blog-image">
                                                        <img src='<%# Eval("Image") %>' alt='<%# Eval("Title") %>' class="img-fluid rounded" />
                                                    </div>
                                                    <div class="blog-content">
                                                        <h5><%# Eval("Title") %></h5>
                                                        <p><small><%# Eval("Date") %></small></p>
                                                        <p><%# Eval("Description") %></p>
                                                    </div>
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
                
                <!-- Carousel Controls -->
                <div class="carousel-controls">
                    <button class="carousel-control-left" type="button" data-bs-target="#blogCarousel" data-bs-slide="prev">
                        <i class="fas fa-arrow-left"></i>
                    </button>
                    <button class="carousel-control-right" type="button" data-bs-target="#blogCarousel" data-bs-slide="next">
                        <i class="fas fa-arrow-right"></i>
                    </button>
                </div>
            </div>
        </div>


 </ContentTemplate>
</asp:UpdatePanel>
</form>


<script type="text/javascript">
let currentReviewIndex = 0;

function updateReview(index) {
    const reviewContainer = document.getElementById('<%= reviewContent.ClientID %>');

    // Add fade-out class to initiate animation
    reviewContainer.classList.add('fade-out');

    // Wait for the fade-out transition to complete before updating the content
    setTimeout(() => {
        const review = reviews[index];
        reviewContainer.innerHTML = `
            <div class="review-content">
                <p>“${review.ReviewText}”</p>
            </div>
            <div class="review-profile">
                <img src="${review.ProfileImage}" alt="User Profile" />
                <span class="review-author">${review.AuthorName}</span>
                <p class="review-role">${review.AuthorRole}</p>
            </div>
        `;

        // Remove fade-out and add fade-in class
        reviewContainer.classList.remove('fade-out');
        reviewContainer.classList.add('fade-in');

        // Remove fade-in class after the animation completes
        setTimeout(() => {
            reviewContainer.classList.remove('fade-in');
        }, 300); // Duration matches the CSS transition time
    }, 300);
}

function prevReview() {
    currentReviewIndex = (currentReviewIndex - 1 + reviews.length) % reviews.length;
    updateReview(currentReviewIndex);
}

function nextReview() {
    currentReviewIndex = (currentReviewIndex + 1) % reviews.length;
    updateReview(currentReviewIndex);
}

// Initialize the first review on page load
document.addEventListener("DOMContentLoaded", () => {
    updateReview(currentReviewIndex);
});

</script>


    <script>
    (function () {
        'use strict';
        const forms = document.querySelectorAll('.needs-validation');
        Array.from(forms).forEach(form => {
            form.addEventListener('submit', event => {
                if (!form.checkValidity()) {
                    event.preventDefault();
                    event.stopPropagation();
                }
                form.classList.add('was-validated');
            }, false);
        });
    })();
</script>



</body>
</html>
