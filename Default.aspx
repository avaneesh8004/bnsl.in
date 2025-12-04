<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="Default" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Professional Blog Insights</title>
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
       :root {
    --primary-color: #4A90E2;
    --secondary-color: #5DADE2;
    --accent-color: #48C9B0;
    --background-light: #F5F7F9;
    --card-background: linear-gradient(135deg, #FFFFFF, #F0F4F8);
    --text-primary: #2C3E50;
    --text-secondary: #34495E;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Inter', sans-serif;
    background-color: var(--background-light);
    color: var(--text-primary);
    line-height: 1.6;
}

.blog-container {
    max-width: 1500px;
    margin: 0 auto;
    padding: 40px 20px;
}

.blog-header {
    display: flex;
    flex-direction: column;
    align-items: center;
    margin-bottom: 50px;
    background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
    padding: 30px;
    border-radius: 20px;
    box-shadow: 0 15px 40px rgba(0,0,0,0.1);
}

.blog-logo {
    font-size: 32px;
    font-weight: 700;
    color: white;
    margin-bottom: 20px;
}

.category-nav {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    gap: 15px;
}

.category-btn {
    background-color: rgba(72, 201, 176, 0.1);
    color: var(--text-primary);
    border: 2px solid rgba(72, 201, 176, 0.2);
    padding: 10px 20px;
    border-radius: 10px;
    cursor: pointer;
    transition: all 0.3s ease;
    font-weight: 500;
}

.category-btn.active {
    background-color: var(--accent-color);
    color: white;
}

.blog-posts {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
    gap: 30px;
}

.blog-card {
    background: var(--card-background);
    border-radius: 15px;
    overflow: hidden;
    transition: all 0.4s ease;
    border: 1px solid rgba(0,0,0,0.05);
    box-shadow: 0 15px 35px rgba(0,0,0,0.1);
    display: flex;
    flex-direction: column;
}

.blog-card:hover {
    transform: scale(1.05);
    box-shadow: 0 20px 45px rgba(0,0,0,0.15);
}

.blog-card-image {
    width: 100%;
    height: 250px;
    object-fit: cover;
    filter: brightness(0.9);
    transition: all 0.3s ease;
}

.blog-card-content {
    padding: 25px;
    flex-grow: 1;
    display: flex;
    flex-direction: column;
    color: var(--text-secondary);
}

.blog-card-title {
    color: var(--text-primary);
    font-weight: 700;
    margin-bottom: 15px;
}

.blog-card-excerpt {
    color: var(--text-secondary);
    opacity: 0.9;
}

.pagination {
    display: flex;
    justify-content: center;
    align-items: center;
    margin-top: 40px;
    gap: 15px;
}

.pagination-btn {
    background-color: var(--primary-color);
    color: white;
    border: none;
    padding: 12px 25px;
    border-radius: 10px;
    cursor: pointer;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
    gap: 10px;
    font-weight: 600;
    box-shadow: 0 10px 20px rgba(0,0,0,0.1);
}

.pagination-btn:hover {
    background-color: var(--accent-color);
    transform: translateY(-3px);
}

.pagination-btn:disabled {
    background-color: #A9A9A9;
    cursor: not-allowed;
    transform: none;
    box-shadow: none;
}

.page-info {
    color: var(--text-secondary);
    font-weight: 500;
}

.author-info {
    display: flex;
    align-items: center;
    margin-top: 15px;
}

.author-avatar {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    margin-right: 10px;
    object-fit: cover;
}

.author-details {
    display: flex;
    flex-direction: column;
}

.author-name {
    font-weight: 600;
    color: var(--primary-color);
}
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




     <div class="blog-container">
        <header class="blog-header">
            <div class="blog-logo">
                BNSL Tech Insights
            </div>
            <nav class="category-nav" id="categoryNavigation">
                <!-- Dynamic categories will load here -->
            </nav>
        </header>

        <main>
            <section class="blog-posts" id="blogPostsContainer">
                <!-- Dynamic blog posts will load here -->
            </section>

            <div class="pagination" id="paginationContainer">
                <button id="prevPage" class="pagination-btn">
                    ← Previous
                </button>
                <span class="page-info" id="pageInfo"></span>
                <button id="nextPage" class="pagination-btn">
                    Next →
                </button>
            </div>
        </main>
    </div>




    <script>
        const blogPosts = [
            {
                id: 1,
                title: "Revolutionizing School ERP Systems",
                excerpt: "Discover how BNSL's cutting-edge ERP transforms educational institution management.",
                category: "ERP Solutions",
                image: "/api/placeholder/350/250",
                date: "2024-01-15",
                author: {
                    name: "Rajesh Kumar",
                    role: "Lead ERP Architect",
                    avatar: "/api/placeholder/40/40"
                }
            },
            {
                id: 2,
                title: "Custom Software Development for Education",
                excerpt: "Explore tailored software solutions addressing unique challenges in academic environments.",
                category: "Custom Development",
                image: "/api/placeholder/350/250",
                date: "2024-01-20",
                author: {
                    name: "Priya Sharma",
                    role: "Software Innovation Lead",
                    avatar: "/api/placeholder/40/40"
                }
            },
            {
                id: 3,
                title: "AI Integration in Educational Technology",
                excerpt: "Leveraging artificial intelligence to enhance learning management systems.",
                category: "Tech Innovations",
                image: "/api/placeholder/350/250",
                date: "2024-01-25",
                author: {
                    name: "Amit Patel",
                    role: "AI Research Director",
                    avatar: "/api/placeholder/40/40"
                }
            },
            {
                id: 4,
                title: "Cloud Solutions for Academic Institutions",
                excerpt: "Scalable cloud infrastructure designed for modern educational needs.",
                category: "Cloud Services",
                image: "/api/placeholder/350/250",
                date: "2024-02-01",
                author: {
                    name: "Sneha Gupta",
                    role: "Cloud Solutions Architect",
                    avatar: "/api/placeholder/40/40"
                }
            },
            {
                id: 5,
                title: "Cybersecurity in Educational Platforms",
                excerpt: "Comprehensive security strategies for protecting digital learning environments.",
                category: "Tech Innovations",
                image: "/api/placeholder/350/250",
                date: "2024-02-10",
                author: {
                    name: "Vikram Singh",
                    role: "Cybersecurity Expert",
                    avatar: "/api/placeholder/40/40"
                }
            },
            {
                id: 6,
                title: "Data Analytics for Educational Insights",
                excerpt: "Transforming educational data into actionable intelligence.",
                category: "Tech Innovations",
                image: "/api/placeholder/350/250",
                date: "2024-02-15",
                author: {
                    name: "Neha Malhotra",
                    role: "Data Science Lead",
                    avatar: "/api/placeholder/40/40"
                }
            }
        ];

        class BlogManager {
            constructor(posts) {
                this.allPosts = posts;
                this.currentCategory = "All";
                this.postsPerPage = 4;
                this.currentPage = 1;

                this.categoryNav = document.getElementById('categoryNavigation');
                this.postsContainer = document.getElementById('blogPostsContainer');
                this.prevBtn = document.getElementById('prevPage');
                this.nextBtn = document.getElementById('nextPage');
                this.pageInfo = document.getElementById('pageInfo');

                this.initCategories();
                this.renderPosts();
                this.setupEventListeners();
            }

            initCategories() {
                const categories = ["All", ...new Set(this.allPosts.map(post => post.category))];
                
                categories.forEach(category => {
                    const btn = document.createElement('button');
                    btn.textContent = category;
                    btn.classList.add('category-btn');
                    
                    btn.addEventListener('click', () => this.filterByCategory(category));
                    
                    if (category === "All") {
                        btn.classList.add('active');
                    }
                    
                    this.categoryNav.appendChild(btn);
                });
            }

            filterByCategory(category) {
                this.currentCategory = category;
                this.currentPage = 1;
                this.renderPosts();
                this.updateCategoryButtons();
            }

            updateCategoryButtons() {
                const buttons = this.categoryNav.querySelectorAll('.category-btn');
                buttons.forEach(btn => {
                    btn.classList.remove('active');
                    if (btn.textContent === this.currentCategory) {
                        btn.classList.add('active');
                    }
                });
            }

            renderPosts() {
                const filteredPosts = this.currentCategory === "All" 
                    ? this.allPosts 
                    : this.allPosts.filter(post => post.category === this.currentCategory);

                const totalPages = Math.ceil(filteredPosts.length / this.postsPerPage);
                const startIndex = (this.currentPage - 1) * this.postsPerPage;
                const endIndex = startIndex + this.postsPerPage;
                const currentPosts = filteredPosts.slice(startIndex, endIndex);

                this.postsContainer.innerHTML = '';
                currentPosts.forEach(post => {
                    const card = document.createElement('article');
                    card.classList.add('blog-card');
                    card.innerHTML = `
                        <img src="${post.image}" alt="${post.title}" class="blog-card-image">
                        <div class="blog-card-content">
                            <h2 style="color: var(--secondary-color)">${post.title}</h2>
                            <p style="color: #B0B0B0; margin: 15px 0;">${post.excerpt}</p>
                            <div class="author-info">
                                <img src="${post.author.avatar}" alt="${post.author.name}" class="author-avatar">
                                <div class="author-details">
                                    <span class="author-name">${post.author.name}</span>
                                    <span style="color: #888;">${post.date}</span>
                                </div>
                            </div>
                        </div>
                    `;
                    this.postsContainer.appendChild(card);
                });

                this.updatePaginationControls(totalPages);
            }

            updatePaginationControls(totalPages) {
                this.prevBtn.disabled = this.currentPage === 1;
                this.nextBtn.disabled = this.currentPage === totalPages;
                this.pageInfo.textContent = `Page ${this.currentPage} of ${totalPages}`;
            }

            setupEventListeners() {
                this.prevBtn.addEventListener('click', () => {
                    if (this.currentPage > 1) {
                        this.currentPage--;
                        this.renderPosts();
                    }
                });

                this.nextBtn.addEventListener('click', () => {
                    const filteredPosts = this.currentCategory === "All" 
                        ? this.allPosts 
                        : this.allPosts.filter(post => post.category === this.currentCategory);
                    
                    const totalPages = Math.ceil(filteredPosts.length / this.postsPerPage);
                    
                    if (this.currentPage < totalPages) {
                        this.currentPage++;
                        this.renderPosts();
                    }
                });
            }
        }

        new BlogManager(blogPosts);
    </script>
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
</body>
</html>

