<%@ Page Language="C#" AutoEventWireup="true" CodeFile="BlogCarousel.aspx.cs" Inherits="BlogCarousel" %>
<!DOCTYPE html>
<html lang="en">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Blog Carousel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&family=Raleway:wght@400;600;700&display=swap" rel="stylesheet">

    <style>
        /* Global Styles */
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
    <form id="form1" runat="server">
        <div class="container">
            <h2>Browse our latest blog articles</h2>

            <!-- Blog Categories -->
            <div class="categories">
                <asp:Button ID="btnAll" runat="server" Text="All" CssClass="active" OnClick="FilterBlogs" CommandArgument="All" />
                <asp:Button ID="btnPodcasts" runat="server" Text="Podcasts and Interviews" OnClick="FilterBlogs" CommandArgument="Podcasts" />
                <asp:Button ID="btnAchievements" runat="server" Text="Achievements" OnClick="FilterBlogs" CommandArgument="Achievements" />
                <asp:Button ID="btnInsights" runat="server" Text="Insights" OnClick="FilterBlogs" CommandArgument="Insights" />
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
    </form>
</body>
</html>