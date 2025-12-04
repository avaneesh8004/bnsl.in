<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Enhanced Blog Page</title>
    <style>
        body {
            margin: 0;
            font-family: 'Arial', sans-serif;
            background-color: #f9f9f9;
            color: #333;
        }

        /* Hero Section */
        .hero {
            background: linear-gradient(to right, #6a11cb, #2575fc);
            color: white;
            text-align: center;
            padding: 50px 20px;
        }

        .hero h1 {
            font-size: 2.8rem;
            margin-bottom: 10px;
        }

        .hero p {
            font-size: 1.2rem;
        }

        /* Blog Section */
        .blog-container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 0 20px;
        }

        .search-bar {
            margin-bottom: 20px;
            display: flex;
            justify-content: center;
        }

        .search-bar input {
            width: 50%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 1rem;
        }

        /* Blog Grid */
        .blog-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(360px, 1fr));
            gap: 20px;
        }

        /* Blog Card */
        .blog-card {
            background: white;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease;
            display: flex;
            flex-direction: column;
            min-height: 500px;
            padding: 15px;
        }

        .blog-card:hover {
            transform: translateY(-5px);
        }

        .blog-card img {
            width: 100%;
            height: 300px;
            object-fit: cover;
            border-radius: 8px;
        }

        .blog-card-content {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .blog-card-content h2 {
            font-size: 1.8rem;
            margin: 15px 0 10px;
        }

        .blog-card-content p {
            font-size: 1.1rem;
            color: #666;
            margin-bottom: 15px;
        }

        .blog-card-content a {
            text-decoration: none;
            color: #2575fc;
            font-weight: bold;
        }

        /* Pagination */
        .pagination {
            display: flex;
            justify-content: center;
            margin: 20px 0;
        }

        .pagination button {
            padding: 10px 15px;
            margin: 0 5px;
            background: #2575fc;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        .pagination button:hover {
            background: #6a11cb;
        }
    </style>
</head>
<body>
    <!-- Hero Section -->
    <header class="hero">
        <h1>Welcome to My Blog</h1>
        <p>Explore insightful articles, tips, and updates.</p>
    </header>

    <!-- Blog Content -->
    <main class="blog-container">
        <!-- Search Bar -->
        <div class="search-bar">
            <input type="text" id="search" placeholder="Search blog posts..." />
        </div>

        <!-- Blog Grid -->
        <div id="blog-posts" class="blog-grid"></div>

        <!-- Pagination -->
        <div class="pagination" id="pagination"></div>
    </main>

    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const blogData = [
                { title: "Blog Post 1", image: "https://static.vecteezy.com/system/resources/thumbnails/003/812/605/small_2x/female-operator-with-the-modern-technology-system-operation-free-vector.jpg", excerpt: "This is an extended description for the first blog post. It contains more detailed content." },
                { title: "Blog Post 2", image: "https://via.placeholder.com/800x600", excerpt: "This is an extended description for the second blog post. It contains more detailed content." },
                { title: "Blog Post 3", image: "https://via.placeholder.com/800x600", excerpt: "This is an extended description for the third blog post. It contains more detailed content." },
                { title: "Blog Post 4", image: "https://via.placeholder.com/800x600", excerpt: "This is an extended description for the fourth blog post. It contains more detailed content." },
                { title: "Blog Post 5", image: "https://via.placeholder.com/800x600", excerpt: "This is an extended description for the fifth blog post. It contains more detailed content." },
                { title: "Blog Post 6", image: "https://via.placeholder.com/800x600", excerpt: "This is an extended description for the sixth blog post. It contains more detailed content." },
                { title: "Blog Post 7", image: "https://via.placeholder.com/800x600", excerpt: "This is an extended description for the seventh blog post. It contains more detailed content." },
                { title: "Blog Post 8", image: "https://via.placeholder.com/800x600", excerpt: "This is an extended description for the eighth blog post. It contains more detailed content." },
                { title: "Blog Post 9", image: "https://via.placeholder.com/800x600", excerpt: "This is an extended description for the ninth blog post. It contains more detailed content." },
                { title: "Blog Post 10", image: "https://via.placeholder.com/800x600", excerpt: "This is an extended description for the tenth blog post. It contains more detailed content." },
            ];

            const postsPerPage = 5;
            let currentPage = 1;

            const blogContainer = document.getElementById('blog-posts');
            const paginationContainer = document.getElementById('pagination');
            const searchInput = document.getElementById('search');

            function renderPosts(page, filter = "") {
                blogContainer.innerHTML = "";

                const start = (page - 1) * postsPerPage;
                const end = start + postsPerPage;

                const filteredData = blogData.filter(post =>
                    post.title.toLowerCase().includes(filter.toLowerCase()) ||
                    post.excerpt.toLowerCase().includes(filter.toLowerCase())
                );

                filteredData.slice(start, end).forEach(post => {
                    const card = document.createElement('div');
                    card.className = 'blog-card';
                    card.innerHTML = `
                        <img src="${post.image}" alt="${post.title}">
                        <div class="blog-card-content">
                            <h2>${post.title}</h2>
                            <p>${post.excerpt}</p>
                            <a href="#">Read More</a>
                        </div>
                    `;
                    blogContainer.appendChild(card);
                });

                renderPagination(filteredData.length, page);
            }

            function renderPagination(totalPosts, currentPage) {
                paginationContainer.innerHTML = "";

                const totalPages = Math.ceil(totalPosts / postsPerPage);

                for (let i = 1; i <= totalPages; i++) {
                    const button = document.createElement('button');
                    button.textContent = i;
                    button.className = i === currentPage ? "active" : "";
                    button.addEventListener('click', () => renderPosts(i));
                    paginationContainer.appendChild(button);
                }
            }

            searchInput.addEventListener('input', (e) => {
                renderPosts(1, e.target.value);
            });

            renderPosts(1);
        });
    </script>
</body>
</html>
