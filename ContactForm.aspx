<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ContactForm.aspx.cs" Inherits="ContactForm" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Form and Reviews</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
  
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&family=Raleway:wght@400;600;700&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

    <style>
/* General Layout Styling */

                  * {
    outline: 1px solid red;
}
body {
  font-family: 'Poppins', sans-serif;
  background: linear-gradient(135deg, #f3f4f7, #e9ecef);
  margin: 0;
  padding: 0;
 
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


    </style>
</head>
<body>
<form id="form1" runat="server" class="needs-validation" novalidate>
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
  <div class="content-wrapper">
        <asp:UpdatePanel ID="updatePanel1" runat="server">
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



<script>

</script>


</body>
</html>
