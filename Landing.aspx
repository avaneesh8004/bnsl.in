<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Landing.aspx.cs" Inherits="Landing" %>

<!DOCTYPE html>
<html lang="en">
<head id="Head1" runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Top-Class Software Development</title>
     <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- jQuery -->
    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600&display=swap" rel="stylesheet">
      <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
      <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://unpkg.com/bs-brain@2.0.4/utilities/bsb-btn-circle/bsb-btn-circle.css">
<link rel="stylesheet" href="https://unpkg.com/bs-brain@2.0.4/utilities/bsb-sep/bsb-sep.css">
<link rel="stylesheet" href="https://unpkg.com/bs-brain@2.0.4/utilities/font-size/font-size.css">
<link rel="stylesheet" href="https://unpkg.com/bs-brain@2.0.4/utilities/padding/padding.css">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- jQuery -->
    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
    
    <!-- Bootstrap Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&family=Raleway:wght@400;600;700&display=swap" rel="stylesheet">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

    <!-- Additional Utilities -->
    <link rel="stylesheet" href="https://unpkg.com/bs-brain@2.0.4/utilities/bsb-btn-circle/bsb-btn-circle.css">
    <link rel="stylesheet" href="https://unpkg.com/bs-brain@2.0.4/utilities/bsb-sep/bsb-sep.css">
    <link rel="stylesheet" href="https://unpkg.com/bs-brain@2.0.4/utilities/font-size/font-size.css">
    <link rel="stylesheet" href="https://unpkg.com/bs-brain@2.0.4/utilities/padding/padding.css">

    <!-- Optional Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <!-- Optional Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
     <script>
    $(document).ready(function () {
      const processItems = $('.process-item');

      // Function to highlight the active process based on scroll position
      function highlightProcess() {
        const scrollPos = $(window).scrollTop();
        const windowHeight = $(window).height();

        let highlighted = false; // Flag to track if a process was highlighted

        processItems.each(function () {
          const itemOffset = $(this).offset().top;
          const itemHeight = $(this).outerHeight();

          // Check if the process is in the viewport with a slight tolerance
          if (scrollPos + windowHeight / 2 >= itemOffset && scrollPos + windowHeight / 2 <= itemOffset + itemHeight - 50) {
            if (!highlighted) {
              processItems.removeClass('active');
              $(this).addClass('active');
              highlighted = true; // Mark this process as highlighted
            }
          }
        });
      }

      // Trigger highlight process initially on page load
      highlightProcess();

      $(window).on('scroll', function () {
        highlightProcess(); // Update the highlighted process on scroll

        // Ensure the first process highlights when at the top of the page
        const scrollPos = $(window).scrollTop();
        if (scrollPos === 0) {
          processItems.removeClass('active');
          processItems.first().addClass('active');
        }

        // Ensure the last process highlights when at the bottom of the page
        const documentHeight = $(document).height();
        const scrollBottom = scrollPos + $(window).height();
        if (scrollBottom >= documentHeight - 10) {
          processItems.removeClass('active');
          processItems.last().addClass('active');
        }
      });

      // Trigger scroll once to set the initial highlight
      $(window).trigger('scroll');
    });
  </script>

            <script>
            // JavaScript to scroll the left-section text to the center
window.addEventListener('scroll', function () {
  const leftSection = document.querySelector('.left-section');
  const scrollPosition = window.scrollY;
  const offsetTop = leftSection.offsetTop;
  
  // Make the left text move up as the user scrolls down
  if (scrollPosition > offsetTop) {
    const transformValue = (scrollPosition - offsetTop) * 0.5; // Adjust multiplier to control the effect
    leftSection.style.transform = `translateY(${transformValue}px)`;
  } else {
    leftSection.style.transform = 'translateY(0px)';
  }
});

    </script>


    <style>
         @import url('https://fonts.cdnfonts.com/css/gilroy-bold');
         * {
    outline: 1px solid red;
}
         
        
body {
            margin: 0; /* Remove default margin */
            padding: 0; /* Remove default padding */
        }

        .navbar.scrolled {
            background-color: rgba(0, 0, 0, 0.9) !important;
            transition: background-color 0.3s ease;
        }

        .hero-section {
            display: flex;
            flex-direction: column; /* Stack elements vertically */
            justify-content: center;
            align-items: flex-start; /* Align text to the left */
             background: url('https://diffco.us/wp-content/themes/diffconew/static-template/build/images/home-v5/video/main_screen_04_2024.mp4') center/cover no-repeat;
          
            padding: 20px;
            overflow: hidden;
            text-align: left; /* Align text to the left */
        }

        .hero-text {
            z-index: 2;
            margin-left:70px;
            margin-bottom: 20px; /* Space between text and cards */
            max-width: 100%; /* Limit text width */
        }

        .hero-text h1 {
            font-family: 'Gilroy-Bold', sans-serif;
    font-size: 4rem; /* Adjust the font size */
      font-weight: 1500;
    line-height: 1.3; /* Control line height for proper spacing */
    max-width: 100%;
        }

        .hero-text p {
            font-size: 20px;
            margin-bottom: 20px;
            color: white;
        }
        .gradient-text {
    background: linear-gradient(90deg, #ff7e5f, #feb47b, #6a11cb, #2575fc); /* Define the gradient colors */
    -webkit-background-clip: text; /* Clip background to text */
    background-clip: text; /* Apply background clip */
    color: transparent; /* Make text color transparent to show the gradient */
}

        .hero-video {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            z-index: -1;
        }

       .cards-section {
    display: flex;
    justify-content: center;
    align-items: center;
    flex-wrap: wrap;
    gap: 30px; /* Reduce space between cards */
    padding: 0; /* Remove padding */
    width: 100%;
    max-width: 1400px; /* Ensure the width is constrained */
    margin: 0 auto; /* Center the section */
}

        .cards-section .card {
            height: 350px; /* Increased card height */
            width: 30%; /* Adjust width to be larger */
            border: none;
            background: #333;
            color: #fff;
            position: relative;
            border-radius: 12px;
            overflow: hidden;
            transition: transform 0.3s ease;
        }
    
        /* Styling for the circular image */
.card-img {
    width: 100px; /* Adjust size as needed */
    height: 100px; /* Match height to width for circular shape */
    border-radius: 50%; /* Makes the image circular */
    position: absolute;
    bottom: 15px; /* Adjust to position at the bottom-left */
    left: 15px; /* Adjust for left alignment */
    object-fit: cover; /* Ensures the image scales without distortion */
}

/* Position "Learn More" in the bottom-right corner */
.learn-more-btn {
    position: absolute;
    bottom: 15px; /* Adjust spacing from the bottom */
    right: 15px; /* Adjust spacing from the right */
    font-size: 14px; /* Adjust font size */
    padding: 5px 10px; /* Adjust padding */
    background-color: #007bff; /* Button background color */
    color: white; /* Button text color */
    border-radius: 4px; /* Rounded corners for the button */
    text-decoration: none; /* Remove underline */
}

/* Trusted Brands Section */
/* Section styling */
.trusted-brands-section {
    width: 100%; /* Full width */
    background-color: black; /* Black background */
    padding: 20px 20px; /* Reduced padding */
     margin-bottom: 50px;
}

/* Container styling */
.trusted-brands-container {
    display: flex; /* Flexbox for horizontal alignment */
    align-items: center; /* Center align text and brands vertically */
    justify-content: flex-start; /* Align items to the left */
    max-width: 1200px; /* Center content within a max-width */
    margin: 0 auto; /* Center the container horizontally */
    gap: 40px; /* Standard gap between text and brands */
    color: white; /* White text for the section */
}

/* Title styling */
.trusted-title {
    font-size: 15px; /* Adjusted size for reduced height */
    font-weight: bold; /* Bold for emphasis */
    line-height: 1.3; /* Proper line spacing */
    margin: 0; /* No margin to reduce height */
}

/* Brands container styling */
.brands-container {
    display: flex; /* Flexbox for horizontal alignment */
    gap: 20px; /* Spacing between brand names */
    flex-wrap: wrap; /* Wrap to the next line if necessary */
    justify-content: flex-start; /* Align to the left */
}

/* Brand names styling */
.brand-name {
    font-size: 16px; /* Adjust font size for compact look */
    font-family: 'Arial', sans-serif; /* Stylish font */
    color: white; /* White text for brands */
    padding: 5px 10px; /* Add some padding around text */
    background: linear-gradient(90deg, #ff7f50, #1e90ff); /* Gradient for stylish effect */
    -webkit-background-clip: text; /* Clip background to text */
    -webkit-text-fill-color: transparent; /* Makes the gradient visible */
    border: 1px solid white; /* Optional border for separation */
    border-radius: 5px; /* Rounded corners */
    text-align: center; /* Center-align text inside */
}



.custom-container {
    text-align: center; /* Center aligns the heading on all screen sizes */
    margin: 0 auto; /* Centers the container */
    padding: 20px;
    color:#fff;
    margin-top:100px;
}

.custom-container h1 {
  font-size: 24px;
  margin-bottom: 40px;
  color:#fff;
}

.custom-card-container 
{
     margin-top:100px;
  display: flex;
  justify-content: center;
  align-items: center;
  position: relative;
  
}

.custom-card {
  width: 400px;
  height: 300px;
  border-radius: 15px;
  background-color: #fff;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
  padding: 20px;
  color: white;
  transform-origin: center center;
  transition: transform 0.3s ease, box-shadow 0.3s ease;
  display: flex;
  flex-direction: column;
  justify-content: center;
  gap: 10px;
  position: relative;
  z-index: 1;
}

/* Individual Card Styles */
.custom-card1 {
  background-color: #a55eea;
  transform: rotate(-5deg);
  z-index: 3; /* Ensures this card is on top */
  margin-right: -10px; /* Connects the edges */
}

.custom-card2 {
  background-color: #4b7bec;
  transform: rotate(3deg);
  z-index: 2; /* Middle layer */
  margin-right: -10px; /* Connects the edges */
}

.custom-card3 {
  background-color: #45aaf2;
  transform: rotate(-3deg);
  z-index: 1; /* Bottom layer */
}

/* Hover Effect */
.custom-card:hover {
  transform: rotate(0deg); /* Straighten the card on hover */
  box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
  z-index: 4; /* Bring the card to the front on hover */
}

.custom-card h2 {
  font-size: 18px;
  font-weight: bold;
  margin-bottom: 10px;
}

.custom-card p {
  font-size: 14px;
  line-height: 1.5;
}

/* Section styles */
/* Section styles */
.services-section {
  text-align: center;
  padding: 40px 20px;
  background-color: #000000;
}

.services-header {
  font-size: 2.5rem;
  display: block;
  margin-bottom: 10px;
}

.subtext {
  font-size: 1rem;
  color: #555;
  display: block;
  margin-bottom: 30px;
}

/* Cards container */
.services-card-container {
  display: flex;
  justify-content: center;
  gap: 20px;
  padding: 10px 0;
  overflow-x: auto; /* Enable horizontal scrolling for smaller screens */
  scrollbar-width: thin;
  scrollbar-color: #bbb #f8f9fa;
}

.services-card-container::-webkit-scrollbar {
  height: 8px;
}

.services-card-container::-webkit-scrollbar-thumb {
  background: #bbb;
  border-radius: 10px;
}

.services-card-container::-webkit-scrollbar-track {
  background: #f8f9fa;
}

/* Individual card styles */
.services-card {
  background: #fff;
  border-radius: 12px;
  box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
  text-align: center;
  padding: 20px 10px;
  width: 150px;
  flex-shrink: 0;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: space-between; /* Space between icon and text */
}

.services-card .icon {
  font-size: 2.5rem;
  color: #6c63ff;
  margin-bottom: 20px;
}

.services-card .card-text {
  font-size: 1rem;
  font-weight: bold;
  color: #333;
  margin: 0;
}

        /* Section: How We Can Help You */
        .help-section {
            padding: 50px 20px;
            text-align: center;
        }

        .help-title {
            font-size: 2rem;
            margin-bottom: 20px;
        }

        .help-content {
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
        }

        .help-card {
            width: 250px;
            background: #1a1a1a;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            transition: transform 0.3s ease;
        }

        .help-card:hover {
            transform: scale(1.05);
        }

        .help-card i {
            font-size: 2.5rem;
            margin-bottom: 10px;
        }

        .help-card h3 {
            font-size: 1.2rem;
            margin: 10px 0;
        }

/* Section: Our Essential Process */

.process-section {
  display: flex;
  justify-content: flex-start;
  align-items: flex-start;
  gap: 20px;
  padding: 20px;
  flex-wrap: wrap; /* Allow sections to stack on smaller screens */
}

.left-section {
  flex: 1;
  display: flex;
  flex-direction: column;
  justify-content: flex-start;
  align-items: flex-start;
  padding: 20px;
  width: 50%; /* Initially 50% width */
  position: sticky;
  top: 10%; /* Adjust as needed to make it stick at a certain point */
  transition: transform 0.3s ease;
}

.left-section h1 {
  margin-bottom: 20px;
}

.left-section button {
  margin-top: 10px;
  padding: 12px 24px;
  background-color: #6200ee;
  color: #fff;
  border: none;
  border-radius: 5px;
  cursor: pointer;
  font-size: 1rem;
}

.right-section {
  flex: 1;
  padding: 50px 20px;
  width: 50%; /* Initially 50% width */
}

.process-item {
  margin-bottom: 80px;
  opacity: 0.6;
  transform: scale(0.95);
  transition: opacity 0.5s ease, transform 0.5s ease;
}

.process-item.active {
  opacity: 1;
  transform: scale(1.05);
}

.process-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.icon-circle {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  background-color: #6200ee;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #fff;
  margin-right: 20px;
  transition: box-shadow 0.5s ease;
}

.process-number {
  font-size: 1.5rem;
  font-weight: bold;
  color: #6200ee;
  text-align: right;
  min-width: 60px;
}

.process-item.active .icon-circle {
  box-shadow: 0 0 15px #6200ee;
}

.process-header h2 {
  font-size: 1.8rem;
  margin: 0;
}

.process-item p {
  font-size: 1rem;
  line-height: 1.8;
  margin-top: 10px;
}

/* services we provide section css */

             /* Styling for the services section */
        .services-wrapper {
            text-align: center;
            padding: 40px 20px;
            font-family: 'Gilroy', Arial, sans-serif; /* Gilroy font */
        }

        .services-wrapper h2 {
            font-size: 2rem;
            margin-bottom: 30px;
            font-weight: bold;
        }

        .services-grid {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
        }

        .service-card {
            width: 48%; /* Two cards per row */
            border: 1px solid #ddd;
            border-radius: 10px;
            background-color: #fff;
            display: flex;
            flex-direction: column;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }

        .card-content {
            display: flex;
            flex-direction: row;
            justify-content: space-between;
            padding: 15px;
        }

        .card-left {
            width: 50%; /* Left side for text */
            text-align: left;
        }

        .card-left h3 {
            font-size: 1.3rem;
            margin-bottom: 10px;
            font-weight: bold;
            color: black; /* Heading color black */
        }

        .card-left p {
            font-size: 0.9rem;
            margin-bottom: 15px;
            color: #555;
        }

        .card-right {
            width: 50%; /* Right side for image */
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .card-right img {
            width: 100%;
            max-width: 150px;
            height: auto;
        }

        .tech-tags {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin: 10px 15px 15px 15px;
        }

        .tech-tags span {
            background-color: #f0f0f0;
            border-radius: 5px;
            padding: 5px 10px;
            font-size: 0.8rem;
            color: #333;
        }
        
       /* Explore our works*/ 
        .article {
                     margin: 20px auto; /* Center the box */
            border: none;
            border-radius: 15px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
            display: flex;
            flex-direction: row; /* Default layout */
            align-items: stretch;
            max-width: 90%; /* Increased width of the card */
            height: auto; /* Adjust height dynamically */
            color: white;
            padding: 20px;
            background: linear-gradient(135deg, #6a11cb, #2575fc); /* Default gradient */
            position: relative;
        }

        .article:nth-child(1) {
            background: linear-gradient(135deg, #ff7e5f, #feb47b);
        }

        .article:nth-child(2) {
            background: linear-gradient(135deg, #43cea2, #185a9d);
        }

        .article:nth-child(3) {
            background: linear-gradient(135deg, #ff9966, #ff5e62);
        }

        .article:nth-child(4) {
            background: linear-gradient(135deg, #56ccf2, #2f80ed);
        }

        .left-section {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between; /* Ensure space between elements */
            gap: 15px;
            position: relative;
        }

        .review {
            font-style: italic;
            color: rgba(248, 249, 250, 0.9);
            padding: 10px 20px;
            border-left: 5px solid rgba(255, 221, 87, 0.8);
            background-color: rgba(255, 255, 255, 0.1);
            border-radius: 10px;
            overflow-wrap: break-word;
            margin-bottom: px; /* Reduced bottom margin for less gap */
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-top: auto; /* Push user info to the bottom */
        }

        .user-info img {
            border-radius: 50%;
            width: 90px;
            height: 90px;
            border: 2px solid white;
        }

        .user-info strong {
            font-size: 1.2em;
        }

        .user-info small {
            display: block;
            font-size: 0.9em;
            color: rgba(248, 249, 250, 0.8);
        }

        .right-section {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
        }

        .right-image {
            width: 90%;
            height: auto;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }

        .article-title {
            font-size: 2em;
            margin-bottom: 10px;
        }

        .tech-stack {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .tech-stack div {
            background-color: rgba(255, 255, 255, 0.2);
            color: white;
            border-radius: 20px;
            padding: 5px 10px;
        }

        @media (max-width: 768px) {
            .article {
                flex-direction: column; /* Stack sections vertically */
                max-width: 90%; /* Adjust width */
                padding: 15px; /* Adjust padding */
            }

            .user-info {
                margin-top: 10px; /* Ensure there's space above */
            }

            .review {
                margin-bottom: 5px; /* Ensure review is above user info */
            }

            .right-image {
                width: 100%; /* Full width image */
            }
        }

        @media (max-width: 576px) {
            .article {
                max-width: 95%; /* Smaller width for very small screens */
            }

            .user-info img {
                width: 70px; /* Smaller profile image */
                height : 70px;
            }

            .review {
                font-size: 0.9em; /* Smaller font size */
                margin-bottom: 5px; /* Ensure space below review */
            }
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


/* Responsive Design */
@media screen and (max-width: 768px) {
  .process-section {
    flex-direction: column;
  }

  .left-section, .right-section {
    width: 100%; /* Full width on small screens */
    padding: 20px;
  }

  .right-section {
    margin-left: 0;
  }

  .process-item {
    margin-bottom: 40px; /* Adjust margin for smaller screens */
  }

  /* Disable the sticky and scrolling effect for smaller screens */
  .left-section {
    position: relative; /* Make it relative for smaller screens */
    top: auto; /* Disable the sticky top behavior */
    transform: none; /* Remove transform when scrolling */
  }
}

@media screen and (max-width: 480px) {
  .left-section h1 {
    font-size: 2rem; /* Smaller font for mobile screens */
  }

  .process-header h2 {
    font-size: 1.6rem; /* Smaller header font size */
  }

  .process-number {
    font-size: 1.2rem; /* Smaller process number */
  }

  .process-item p {
    font-size: 0.9rem; /* Smaller text for mobile screens */
  }
}



/* Responsive styling Services*/
@media (max-width: 768px) {
  .services-header {
    font-size: 2rem;
  }

  .services-card-container {
    justify-content: flex-start;
    gap: 15px;
    padding: 10px;
  }

  .services-card {
    width: 140px;
  }
}



        @media (max-width: 768px) {
            .hero-text h1 {
                font-size: 32px;
            }
            .hero-text p {
                font-size: 16px;
            }

            /* Adjust card width and height for smaller screens */
            .cards-section .card {
                width: 100%; /* Cards take full width on small screens */
                height: 250px; /* Smaller card height */
                margin-bottom: 20px;
            }

            .trusted-brands img {
                max-width: 80px;
                margin: 10px;
            }
        }

        @media (max-width: 576px) {
            .navbar-nav {
                flex-direction: column;
                text-align: center;
            }
            .hero-text h1 {
                font-size: 24px;
            }
            .hero-text p {
                font-size: 14px;
            }
        }
   
   /* Responsive Design */
@media (max-width: 768px) {
  .custom-card-container {
    flex-direction: column; /* Stack the cards vertically */
    align-items: center;
  }

  .custom-card {
    transform: rotate(0deg); /* Remove the tilt */
    margin-right: 0;
    width: 90%; /* Full width with some margin */
    height: auto; /* Allow height to adjust automatically */
  }
}

@media (max-width: 480px) {
  .custom-container h1 {
    font-size: 20px; /* Adjust heading size for small screens */
    margin-bottom: 20px;
  }

  .custom-card {
    width: 100%; /* Full width for very small screens */
    height: 250px; /* Increase card height */
    padding: 15px; /* Adjust padding */
  }

  .custom-card h2 {
    font-size: 16px; /* Slightly smaller title */
  }

  .custom-card p {
    font-size: 12px; /* Smaller text for readability */
  }
}




/*** Spinner ***/
#loading-screen {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background-color: #ffffff; /* Background color of loading screen */
  display: flex;
  justify-content: center;
  align-items: center;
  z-index: 9999;
}

/* Spinner */
.spinner {
  width: 50px;
  height: 50px;
  border: 5px solid #f3f3f3; /* Light gray */
  border-top: 5px solid #3498db; /* Blue */
  border-radius: 50%;
  animation: spin 1s linear infinite;
}

/* Keyframes for spinner animation */
@keyframes spin {
  0% {
    transform: rotate(0deg);
  }
  100% {
    transform: rotate(360deg);
  }
}
    </style>

    <script>
window.addEventListener('load', function () {
  const loadingScreen = document.getElementById('loading-screen');
  const content = document.getElementById('content');

  // Hide the loading screen
  loadingScreen.style.display = 'none';

  // Show the main content
  content.style.display = 'block';
});

    </script>
</head>
<body>
   <form id="form1" runat="server" class="needs-validation" novalidate>

 <!-- Spinner Start -->
   <div id="loading-screen">
  <div class="spinner"></div>
</div>
 <!-- Spinner End -->
 
   

        <nav class="navbar navbar-expand-lg navbar-dark bg-dark px-4">
            <a class="navbar-brand" href="#">BNSL</a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav mx-auto">
                    <li class="nav-item"><a class="nav-link" href="#">About us</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Cases</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Services</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Solutions</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Clients</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Blog</a></li>
                </ul>
                <a class="btn btn-warning text-dark" href="#">Let’s Chat</a>
            </div>
        </nav>



           <!-- Section with Video Background -->

         <div class="content">
        <div class="hero-section">
                      <video autoplay muted loop class="hero-video">
            <source src="https://diffco.us/wp-content/themes/diffconew/static-template/build/images/home-v5/video/main_screen_04_2024.mp4" type="video/mp4">
            Your browser does not support the video tag.
        </video>
        <div class="hero-text">
    <p class="mb-3 text-White">Based in <strong>Noida</strong>. Operate worldwide.</p>
    <h1>Empower your business <br> with <span class="gradient-text">top-class software development</span></h1>
</div>

            <div class="cards-section">
                <!-- Cards -->
                <div class="card">
                    <div class="card-body">
                        <h5 class="card-title">Team Augmentation</h5>
                        <p class="card-text">Enabling your team to reach project goals.</p>
                        <a href="#" class="learn-more-btn">Learn More</a>
                        <img src="data:image/png;base64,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" alt="Team" class="card-img">
                    </div>
                </div>
                <div class="card">
                    <div class="card-body">
                        <h5 class="card-title">Custom Software Development</h5>
                        <p class="card-text">Build software tailored to your business.</p>
                        <a href="#" class="learn-more-btn">Learn More</a>
                        <img src="data:image/png;base64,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" class="card-img" alt="Custom">
                    </div>
                </div>
                <div class="card">
                    <div class="card-body">
                        <h5 class="card-title">AI Development</h5>
                        <p class="card-text">Disrupt the market.</p>
                        <a href="#" class="learn-more-btn">Learn More</a>
                        <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRXoGcY0Sb4eJgwt-K6ke2JxZ9-EEZLd4b6dQ&s" class="card-img" alt="AI">
                    </div>
                </div>
            </div>
        </div>
 </div>    







        <!-- Trusted Brands -->



        

<section class="trusted-brands-section">
    <div class="trusted-brands-container">
        <div class="trusted-text">
            <h2 class="trusted-title">TRUSTED BY <br> LEADING BRANDS AND STARTUPS</h2>
        </div>
        <div class="brands-container">
            <span class="brand-name">Brand 1</span>
            <span class="brand-name">Brand 2</span>
            <span class="brand-name">Brand 3</span>
            <span class="brand-name">Brand 4</span>
            <span class="brand-name">Brand 5</span>
        </div>
    </div>
</section>

<div class="custom-container">
  <h1>How BNSL helps you deliver the best results</h1>
  <div class="custom-card-container">
    <div class="custom-card custom-card1">
      <h2>Clear Communication</h2>
      <p>We build relationships based on integrity and trust, ensuring clear and effective communication.</p>
    </div>
    <div class="custom-card custom-card2">
      <h2>Customer-Centric Approach</h2>
      <p>We tailor solutions to your unique needs, ensuring success and growth for your business.</p>
    </div>
    <div class="custom-card custom-card3">
      <h2>Innovation and Excellence</h2>
      <p>We consistently deliver innovative and high-quality solutions at the cutting edge of technology.</p>
    </div>
  </div>
</div>


    <!-- Our Expertise -->






    <!-- Include Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet" />
     <asp:Panel ID="servicesSection" CssClass="services-section" runat="server">
        <asp:Label ID="lblHeader" runat="server" CssClass="services-header" Text="How We Can Help You"></asp:Label>
        <asp:Label ID="lblSubtext" runat="server" CssClass="subtext" Text="Using powerful, industry-specific software solutions, our team can help you achieve your business goals."></asp:Label>

        <asp:Panel ID="servicesCardContainer" CssClass="services-card-container" runat="server">
            <asp:Panel ID="cardHealthcare" CssClass="services-card" runat="server">
                <i class="fas fa-heartbeat icon"></i>
                <asp:Label ID="lblHealthcare" runat="server" CssClass="card-text" Text="Healthcare"></asp:Label>
            </asp:Panel>

            <asp:Panel ID="cardFinance" CssClass="services-card" runat="server">
                <i class="fas fa-wallet icon"></i>
                <asp:Label ID="lblFinance" runat="server" CssClass="card-text" Text="Finance"></asp:Label>
            </asp:Panel>

            <asp:Panel ID="cardTechnology" CssClass="services-card" runat="server">
                <i class="fas fa-microchip icon"></i>
                <asp:Label ID="lblTechnology" runat="server" CssClass="card-text" Text="Technology"></asp:Label>
            </asp:Panel>

            <asp:Panel ID="cardRetail" CssClass="services-card" runat="server">
                <i class="fas fa-store icon"></i>
                <asp:Label ID="lblRetail" runat="server" CssClass="card-text" Text="Retail and E-commerce"></asp:Label>
            </asp:Panel>

            <asp:Panel ID="cardSaaS" CssClass="services-card" runat="server">
                <i class="fas fa-cloud icon"></i>
                <asp:Label ID="lblSaaS" runat="server" CssClass="card-text" Text="SaaS"></asp:Label>
            </asp:Panel>

            <asp:Panel ID="cardBusiness" CssClass="services-card" runat="server">
                <i class="fas fa-briefcase icon"></i>
                <asp:Label ID="lblBusiness" runat="server" CssClass="card-text" Text="Business Services"></asp:Label>
            </asp:Panel>

            <asp:Panel ID="cardMedia" CssClass="services-card" runat="server">
                <i class="fas fa-film icon"></i>
                <asp:Label ID="lblMedia" runat="server" CssClass="card-text" Text="Media and Entertainment"></asp:Label>
            </asp:Panel>

            <asp:Panel ID="cardAI" CssClass="services-card" runat="server">
                <i class="fas fa-brain icon"></i>
                <asp:Label ID="lblAI" runat="server" CssClass="card-text" Text="AI"></asp:Label>
            </asp:Panel>
        </asp:Panel>
    </asp:Panel>


 
    <!-- Processssss Sectionnnn -->




<section class="process-section">
  <div class="left-section">
    <h1>Our Essential Process</h1>
    <button>Work With Us!</button>
  </div>

  <div class="right-section">
    <div class="process-item" id="process-1">
      <div class="process-header">
        <div class="icon-circle">
          <i class="fas fa-tasks"></i>
        </div>
        <h2>Planning</h2>
        <span class="process-number">01</span>
      </div>
      <p>
        At the start of each project, we work with our customers to build a solid project plan. The initial scope document can come from the client or a combined process of phone calls and in-person meetings.
      </p>
    </div>
    <div class="process-item" id="process-2">
      <div class="process-header">
        <div class="icon-circle">
          <i class="fas fa-drafting-compass"></i>
        </div>
        <h2>Wireframing</h2>
        <span class="process-number">02</span>
      </div>
      <p>
        Once the project plan and scope have been finalized, our wireframing team determines the placement of all objects on each page. This is an important stage to agree on the final layout.
      </p>
    </div>
    <div class="process-item" id="process-3">
      <div class="process-header">
        <div class="icon-circle">
          <i class="fas fa-pencil-ruler"></i>
        </div>
        <h2>Design</h2>
        <span class="process-number">03</span>
      </div>
      <p>
        After the wireframes are finalized, our design team creates the final appearance and functionality of the application. Clickable versions are provided for better understanding before coding.
      </p>
    </div>
    <div class="process-item" id="process-4">
      <div class="process-header">
        <div class="icon-circle">
          <i class="fas fa-code"></i>
        </div>
        <h2>Code</h2>
        <span class="process-number">04</span>
      </div>
      <p>
        With finalized designs, we begin coding the application. As an Agile development shop, we break projects into sprints for regular reviews and progress tracking.
      </p>
    </div>
    <div class="process-item" id="process-5">
      <div class="process-header">
        <div class="icon-circle">
          <i class="fas fa-bug"></i>
        </div>
        <h2>Testing</h2>
        <span class="process-number">05</span>
      </div>
      <p>
        Testing ensures the product is functional, reliable, and user-friendly. This step includes identifying defects, bugs, and usability issues before public release.
      </p>
    </div>
    <div class="process-item" id="process-6">
      <div class="process-header">
        <div class="icon-circle">
          <i class="fas fa-rocket"></i>
        </div>
        <h2>Deployment</h2>
        <span class="process-number">06</span>
      </div>
      <p>
        After QA and approvals, we deploy the application to its final destination, guiding clients through hosting options and final steps.
      </p>
    </div>
  </div>
</section>





<%--services we provide--%>






    <div class="services-wrapper">
        <h2>Services We Provide</h2>
        <div class="services-grid">
            <!-- Team Augmentation -->
            <div class="service-card">
                <div class="card-content">
                    <div class="card-left">
                        <h3>Team Augmentation</h3>
                        <p>We provide engineers or teams tailored to your project, ensuring skill and compatibility with your goals.</p>
                    </div>
                    <div class="card-right">
                        <img src="path-to-team-augmentation-image.png" alt="Team Augmentation">
                    </div>
                </div>
                <div class="tech-tags">
                    <span>Cultural fit</span>
                    <span>Top 1%</span>
                    <span>Instant hire</span>
                </div>
            </div>

            <!-- AI Development -->
            <div class="service-card">
                <div class="card-content">
                    <div class="card-left">
                        <h3>AI Development</h3>
                        <p>Our expertise includes AI, data analysis, machine learning, and advanced technology implementation.</p>
                    </div>
                    <div class="card-right">
                        <img src="path-to-ai-image.png" alt="AI Development">
                    </div>
                </div>
                <div class="tech-tags">
                    <span>TensorFlow</span>
                    <span>Python</span>
                    <span>PyTorch</span>
                    <span>LLMs</span>
                </div>
            </div>

            <!-- Mobile Development -->
            <div class="service-card">
                <div class="card-content">
                    <div class="card-left">
                        <h3>Mobile Development</h3>
                        <p>We build high-quality native and cross-platform mobile apps for iOS and Android platforms.</p>
                    </div>
                    <div class="card-right">
                        <img src="path-to-mobile-image.png" alt="Mobile Development">
                    </div>
                </div>
                <div class="tech-tags">
                    <span>React Native</span>
                    <span>Flutter</span>
                    <span>Swift</span>
                    <span>Java</span>
                    <span>Kotlin</span>
                </div>
            </div>

            <!-- Backend Development -->
            <div class="service-card">
                <div class="card-content">
                    <div class="card-left">
                        <h3>Back-End Development</h3>
                        <p>We create scalable and secure backend solutions for web and mobile applications.</p>
                    </div>
                    <div class="card-right">
                        <img src="path-to-backend-image.png" alt="Back-End Development">
                    </div>
                </div>
                <div class="tech-tags">
                    <span>Node.js</span>
                    <span>Python</span>
                    <span>Java</span>
                    <span>C#</span>
                </div>
            </div>
            
            <!-- Front-End Development -->
<div class="service-card">
    <div class="card-content">
        <div class="card-left">
            <h3>Front-End Development</h3>
            <p>We create responsive and modern web interfaces using the latest frontend technologies for a seamless user experience.</p>
        </div>
        <div class="card-right">
            <img src="path-to-frontend-image.png" alt="Front-End Development">
        </div>
    </div>
    <div class="tech-tags">
        <span>React</span>
        <span>Angular</span>
        <span>Bootstrap</span>
        <span>HTML5</span>
        <span>CSS3</span>
    </div>
</div>

<!-- Web Development -->
<div class="service-card">
    <div class="card-content">
        <div class="card-left">
            <h3>Web Development</h3>
            <p>We develop custom, scalable, and CMS-based web solutions tailored to meet your business needs.</p>
        </div>
        <div class="card-right">
            <img src="path-to-web-development-image.png" alt="Web Development">
        </div>
    </div>
    <div class="tech-tags">
        <span>WordPress</span>
        <span>Shopify</span>
        <span>Magento</span>
        <span>HTML</span>
        <span>JavaScript</span>
    </div>
</div>

<!-- Customized Development -->
<div class="service-card">
    <div class="card-content">
        <div class="card-left">
            <h3>Customized Development</h3>
            <p>We deliver bespoke software solutions to meet specific client requirements with precision and scalability.</p>
        </div>
        <div class="card-right">
            <img src="path-to-customized-image.png" alt="Customized Development">
        </div>
    </div>
    <div class="tech-tags">
        <span>Java</span>
        <span>.NET</span>
        <span>MySQL</span>
        <span>MongoDB</span>
        <span>API Integration</span>
    </div>
</div>

<!-- Cloud Solutions -->
<div class="service-card">
    <div class="card-content">
        <div class="card-left">
            <h3>Cloud Solutions</h3>
            <p>We design and implement cloud-based solutions to improve business scalability and efficiency.</p>
        </div>
        <div class="card-right">
            <img src="path-to-cloud-image.png" alt="Cloud Solutions">
        </div>
    </div>
    <div class="tech-tags">
        <span>AWS</span>
        <span>Azure</span>
        <span>Google Cloud</span>
        <span>Kubernetes</span>
        <span>Docker</span>
    </div>
</div>
        </div>
    </div>






        <!-- Testimonials -->






          <div>
        <h1 class="main-heading">Our cases and testimonials from delighted clients</h1>
        <asp:Repeater ID="RepeaterCards" runat="server">
            <ItemTemplate>
                <div class="article">
                    <div class="left-section">
                        <h5 class="article-title"><%# Eval("Title") %></h5>
                        <div class="tech-stack">
                            <%# string.Join("", ((List<string>)Eval("TechStack")).ConvertAll(t => "<div>" + t + "</div>").ToArray()) %>
                        </div>
                        <p class="article-text"><%# Eval("Description") %></p>
                        <p class="review"><%# Eval("Review") %></p>
                        <div class="user-info">
                            <img src='<%# Eval("UserImageUrl") %>' alt="User Image" />
                            <div>
                                <strong><%# Eval("UserName") %></strong>
                                <small><%# Eval("Designation") %></small>
                            </div>
                        </div>
                    </div>
                    <div class="right-section">
                        <img src='<%# Eval("RightImageUrl") %>' alt="Right Image" class="right-image" />
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
        </div>



            <!-- Contact Form -->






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





   <!-- Blogsssssss -->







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





<!-- footer -->




<!-- Footer 16 - Bootstrap Brain Component -->
<footer class="py-4 py-md-5 bg-black">

  <!-- Logo & SM - Bootstrap Brain Component -->
  <div>
    <div class="container border-bottom border-dark pb-4">
      <div class="row gy-3 align-items-sm-center">
        <div class="col-12 col-sm-6">
          <div class="footer-logo-wrapper text-start">
            <a href="#!">
              <img src="./assets/img/bsb-logo-light.svg" alt="BootstrapBrain Logo" class="img-fluid">
            </a>
          </div>
        </div>
        <div class="col-12 col-sm-6">
          <div class="social-media-wrapper">
            <ul class="m-0 list-unstyled d-flex justify-content-sm-end gap-2">
              <li>
                <a href="#!" class="btn btn-outline-light bsb-btn-circle bsb-btn-circle">
                  <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" fill="currentColor" class="bi bi-facebook text-lightx" viewBox="0 0 16 16">
                    <path d="M16 8.049c0-4.446-3.582-8.05-8-8.05C3.58 0-.002 3.603-.002 8.05c0 4.017 2.926 7.347 6.75 7.951v-5.625h-2.03V8.05H6.75V6.275c0-2.017 1.195-3.131 3.022-3.131.876 0 1.791.157 1.791.157v1.98h-1.009c-.993 0-1.303.621-1.303 1.258v1.51h2.218l-.354 2.326H9.25V16c3.824-.604 6.75-3.934 6.75-7.951" />
                  </svg>
                </a>
              </li>
              <li>
                <a href="#!" class="btn btn-outline-light bsb-btn-circle bsb-btn-circle">
                  <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-twitter-x" viewBox="0 0 16 16">
                    <path d="M12.6.75h2.454l-5.36 6.142L16 15.25h-4.937l-3.867-5.07-4.425 5.07H.316l5.733-6.57L0 .75h5.063l3.495 4.633L12.601.75Zm-.86 13.028h1.36L4.323 2.145H2.865z" />
                  </svg>
                </a>
              </li>
              <li>
                <a href="#!" class="btn btn-outline-light bsb-btn-circle bsb-btn-circle">
                  <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-linkedin" viewBox="0 0 16 16">
                    <path d="M0 1.146C0 .513.526 0 1.175 0h13.65C15.474 0 16 .513 16 1.146v13.708c0 .633-.526 1.146-1.175 1.146H1.175C.526 16 0 15.487 0 14.854zm4.943 12.248V6.169H2.542v7.225zm-1.2-8.212c.837 0 1.358-.554 1.358-1.248-.015-.709-.52-1.248-1.342-1.248S2.4 3.226 2.4 3.934c0 .694.521 1.248 1.327 1.248zm4.908 8.212V9.359c0-.216.016-.432.08-.586.173-.431.568-.878 1.232-.878.869 0 1.216.662 1.216 1.634v3.865h2.401V9.25c0-2.22-1.184-3.252-2.764-3.252-1.274 0-1.845.7-2.165 1.193v.025h-.016l.016-.025V6.169h-2.4c.03.678 0 7.225 0 7.225z" />
                  </svg>
                </a>
              </li>
              <li>
                <a href="#!" class="btn btn-outline-light bsb-btn-circle bsb-btn-circle">
                  <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-youtube" viewBox="0 0 16 16">
                    <path d="M8.051 1.999h.089c.822.003 4.987.033 6.11.335a2.01 2.01 0 0 1 1.415 1.42c.101.38.172.883.22 1.402l.01.104.022.26.008.104c.065.914.073 1.77.074 1.957v.075c-.001.194-.01 1.108-.082 2.06l-.008.105-.009.104c-.05.572-.124 1.14-.235 1.558a2.01 2.01 0 0 1-1.415 1.42c-1.16.312-5.569.334-6.18.335h-.142c-.309 0-1.587-.006-2.927-.052l-.17-.006-.087-.004-.171-.007-.171-.007c-1.11-.049-2.167-.128-2.654-.26a2.01 2.01 0 0 1-1.415-1.419c-.111-.417-.185-.986-.235-1.558L.09 9.82l-.008-.104A31 31 0 0 1 0 7.68v-.123c.002-.215.01-.958.064-1.778l.007-.103.003-.052.008-.104.022-.26.01-.104c.048-.519.119-1.023.22-1.402a2.01 2.01 0 0 1 1.415-1.42c.487-.13 1.544-.21 2.654-.26l.17-.007.172-.006.086-.003.171-.007A100 100 0 0 1 7.858 2zM6.4 5.209v4.818l4.157-2.408z" />
                  </svg>
                </a>
              </li>
              <li>
                <a href="#!" class="btn btn-outline-light bsb-btn-circle bsb-btn-circle">
                  <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-reddit" viewBox="0 0 16 16">
                    <path d="M6.167 8a.83.83 0 0 0-.83.83c0 .459.372.84.83.831a.831.831 0 0 0 0-1.661m1.843 3.647c.315 0 1.403-.038 1.976-.611a.23.23 0 0 0 0-.306.213.213 0 0 0-.306 0c-.353.363-1.126.487-1.67.487-.545 0-1.308-.124-1.671-.487a.213.213 0 0 0-.306 0 .213.213 0 0 0 0 .306c.564.563 1.652.61 1.977.61zm.992-2.807c0 .458.373.83.831.83s.83-.381.83-.83a.831.831 0 0 0-1.66 0z" />
                    <path d="M16 8A8 8 0 1 1 0 8a8 8 0 0 1 16 0m-3.828-1.165c-.315 0-.602.124-.812.325-.801-.573-1.9-.945-3.121-.993l.534-2.501 1.738.372a.83.83 0 1 0 .83-.869.83.83 0 0 0-.744.468l-1.938-.41a.2.2 0 0 0-.153.028.2.2 0 0 0-.086.134l-.592 2.788c-1.24.038-2.358.41-3.17.992-.21-.2-.496-.324-.81-.324a1.163 1.163 0 0 0-.478 2.224q-.03.17-.029.353c0 1.795 2.091 3.256 4.669 3.256s4.668-1.451 4.668-3.256c0-.114-.01-.238-.029-.353.401-.181.688-.592.688-1.069 0-.65-.525-1.165-1.165-1.165" />
                  </svg>
                </a>
              </li>
              <li>
                <a href="#!" class="btn btn-outline-light bsb-btn-circle bsb-btn-circle">
                  <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-dribbble" viewBox="0 0 16 16">
                    <path fill-rule="evenodd" d="M8 0C3.584 0 0 3.584 0 8s3.584 8 8 8c4.408 0 8-3.584 8-8s-3.592-8-8-8m5.284 3.688a6.8 6.8 0 0 1 1.545 4.251c-.226-.043-2.482-.503-4.755-.217-.052-.112-.096-.234-.148-.355-.139-.33-.295-.668-.451-.99 2.516-1.023 3.662-2.498 3.81-2.69zM8 1.18c1.735 0 3.323.65 4.53 1.718-.122.174-1.155 1.553-3.584 2.464-1.12-2.056-2.36-3.74-2.551-4A7 7 0 0 1 8 1.18m-2.907.642A43 43 0 0 1 7.627 5.77c-3.193.85-6.013.833-6.317.833a6.87 6.87 0 0 1 3.783-4.78zM1.163 8.01V7.8c.295.01 3.61.053 7.02-.971.199.381.381.772.555 1.162l-.27.078c-3.522 1.137-5.396 4.243-5.553 4.504a6.82 6.82 0 0 1-1.752-4.564zM8 14.837a6.8 6.8 0 0 1-4.19-1.44c.12-.252 1.509-2.924 5.361-4.269.018-.009.026-.009.044-.017a28.3 28.3 0 0 1 1.457 5.18A6.7 6.7 0 0 1 8 14.837m3.81-1.171c-.07-.417-.435-2.412-1.328-4.868 2.143-.338 4.017.217 4.251.295a6.77 6.77 0 0 1-2.924 4.573z" />
                  </svg>
                </a>
              </li>
            </ul>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- Widgets Link - Bootstrap Brain Component -->
  <section class="py-4 py-md-5 py-xl-7 py-xxl-10">
    <div class="container">
      <div class="row gy-4 gy-md-0">
        <div class="col-6 col-md-3">
          <div class="link-wrapper">
            <h4 class="mb-3 fw-bold fs-7 text-light">Accessibility</h4>
            <ul class="m-0 list-unstyled">
              <li class="mb-1">
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Accessibility Statement
                </a>
              </li>
              <li class="mb-1">
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  ADA Compliance
                </a>
              </li>
              <li class="mb-1">
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Assistive Technologies
                </a>
              </li>
              <li class="mb-1">
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Accessibility Resources
                </a>
              </li>
              <li>
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Accessibility Standards
                </a>
              </li>
              <li>
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Design Guidelines
                </a>
              </li>
            </ul>
          </div>
        </div>
        <div class="col-6 col-md-3">
          <div class="link-wrapper">
            <h4 class="mb-3 fw-bold fs-7 text-light">Store</h4>
            <ul class="m-0 list-unstyled">
              <li class="mb-1">
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Shop Now
                </a>
              </li>
              <li class="mb-1">
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Product Categories
                </a>
              </li>
              <li class="mb-1">
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Special Offers
                </a>
              </li>
              <li>
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  New Releases
                </a>
              </li>
              <li class="mb-1">
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Exclusive Deals
                </a>
              </li>
            </ul>
          </div>
        </div>
        <div class="col-6 col-md-3">
          <div class="link-wrapper">
            <h4 class="mb-3 fw-bold fs-7 text-light">Partnerships</h4>
            <ul class="m-0 list-unstyled">
              <li class="mb-1">
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Partners
                </a>
              </li>
              <li class="mb-1">
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Affiliates
                </a>
              </li>
              <li class="mb-1">
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Collaborations
                </a>
              </li>
              <li class="mb-1">
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Strategic Alliances
                </a>
              </li>
            </ul>
          </div>
        </div>
        <div class="col-6 col-md-3">
          <div class="link-wrapper">
            <h4 class="mb-3 fw-bold fs-7 text-light">Communities</h4>
            <ul class="m-0 list-unstyled">
              <li class="mb-1">
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Contributions
                </a>
              </li>
              <li class="mb-1">
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Community Engagement
                </a>
              </li>
              <li class="mb-1">
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Donate
                </a>
              </li>
              <li class="mb-1">
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Volunteer Opportunities
                </a>
              </li>
              <li>
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Local Initiatives
                </a>
              </li>
              <li>
                <a href="#!" class="link-opacity-75 link-opacity-100-hover text-decoration-none fs-8 link-light">
                  Community Partnerships
                </a>
              </li>
            </ul>
          </div>
        </div>
      </div>
    </div>
  </section>


  <!-- Copyright & Links - Bootstrap Brain Component -->
  <div>
    <div class="container border-top border-dark pt-4">
      <div class="row gy-3 align-items-lg-center">
        <div class="col-12 col-lg-6 order-1 order-lg-0">
          <div class="copyright-wrapper d-block mb-1 fs-7 text-light text-start">
            &copy; 2024. All Rights Reserved.
          </div>
          <div class="credit-wrapper d-block text-light fs-8 text-start">
            Built by<a href="https://bootstrapbrain.com/" class="link-opacity-0 link-opacity-75-hover link-light text-decoration-none">
              BootstrapBrain</a> with <span class="text-primary">&#9829;</span>
          </div>
        </div>
        <div class="col-12 col-lg-6">
          <div class="link-wrapper">
            <ul class="m-0 list-unstyled d-flex justify-content-centerX justify-content-lg-end gap-2 gap-md-3">
              <li>
                <a href="#!" class="link-underline-opacity-0 link-opacity-75-hover link-offset-1 link-light fs-8 d-flex align-items-center pe-2 pe-md-3 bsb-sep bsb-sep-border">
                  Shipping
                </a>
              </li>
              <li>
                <a href="#!" class="link-underline-opacity-0 link-opacity-75-hover link-offset-1 link-light fs-8 d-flex align-items-center pe-2 pe-md-3 bsb-sep bsb-sep-border">
                  Refund
                </a>
              </li>
              <li>
                <a href="#!" class="link-underline-opacity-0 link-opacity-75-hover link-offset-1 link-light fs-8 d-flex align-items-center pe-2 pe-md-3 bsb-sep bsb-sep-border">
                  Warranty
                </a>
              </li>
              <li>
                <a href="#!" class="link-underline-opacity-0 link-opacity-75-hover link-offset-1 link-light fs-8 d-flex align-items-center pe-2 pe-md-3 bsb-sep bsb-sep-border">
                  Privacy
                </a>
              </li>
              <li>
                <a href="#!" class="link-underline-opacity-0 link-opacity-75-hover link-offset-1 link-light fs-8 d-flex align-items-center">
                  Security
                </a>
              </li>
            </ul>
          </div>
        </div>
      </div>
    </div>
  </div>

</footer>


</form>



<!-- JavaScript for Review Navigation -->
<script type="text/javascript">
    // Function to scroll through reviews
    function scrollReviews(direction) {
        var container = document.querySelector('.reviews-container');
        var scrollAmount = container.offsetWidth; // How much to scroll

        // Adjust scroll position based on direction
        container.scrollBy({
            left: direction * scrollAmount,
            behavior: 'smooth'
        });
    }

    // Event listeners for arrow buttons
    document.querySelector('.left-arrow').addEventListener('click', function () {
        scrollReviews(-1);
    });

    document.querySelector('.right-arrow').addEventListener('click', function () {
        scrollReviews(1);
    });

</script>


<script type="text/javascript">
  let currentReviewIndex = 0;

function updateReview(index) {
    const reviewContainer = document.getElementById('<%= reviewContent.ClientID %>');
    
    // Fade out the review content
    reviewContainer.style.opacity = 0;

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

        // Fade the review content back in
        reviewContainer.style.opacity = 1;
    }, 300);  // Delay must match the CSS transition duration (0.3s)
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
