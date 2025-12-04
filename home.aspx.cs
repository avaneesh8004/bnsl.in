using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net;
using System.Text;
using System.Web.UI;
using System.Text.RegularExpressions;
using System.IO;
using System.Web.Script.Serialization;
using System.Collections.Generic;
using System.Linq;

public partial class home : System.Web.UI.Page
{
 private int BlogsPerPage = 3;
    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {
            BindCards();
            LoadBlogs("All");
            // Load reviews and send them to the frontend
            List<Review> reviews = GetReviewsFromDatabase();
            string reviewsJson = new JavaScriptSerializer().Serialize(reviews);
            string script = string.Format("var reviews = {0};", reviewsJson);
            ClientScript.RegisterStartupScript(this.GetType(), "SetReviews", script, true);
        }
    }

    private List<Review> GetReviewsFromDatabase()
    {
        // Replace this with actual database fetching logic. Below is sample hardcoded data.
        return new List<Review>
    {
        new Review
        {
            ReviewText = "Diffco supplied us with the skilled engineers we needed to meet our ambitious goals",
             ProfileImage = "img/author1.jpg",
            AuthorName = "Razvan Spatariu",
            AuthorRole = "Sr. Software Engineering Manager at Multiverse"
        },
        new Review
        {
            ReviewText = "The collaboration with Diffco was seamless. They understood our requirements.",
             ProfileImage = "img/author2.jpg",
            AuthorName = "Maria Taylor",
            AuthorRole = "Product Manager at TechCorp"
        },
        new Review
        {
            ReviewText = "Diffco's team provided amazing support throughout the project.",
             ProfileImage = "img/author3.jpg",
            AuthorName = "John Doe",
            AuthorRole = "CEO at StartupX"
        }
    };
    }

    private List<Blog> FetchBlogs()
    {
        // Replace this with a database call or API request
        return new List<Blog>
        {
            new Blog("Why Hire LATAM Developers", "November 8, 2024", "As we enter the era of AI...", "https://images.pexels.com/photos/267371/pexels-photo-267371.jpeg?auto=compress&cs=tinysrgb&w=600", "Insights"),
            new Blog("Diffco Partners with Optimizely", "September 3, 2024", "We're excited to announce...", "https://images.pexels.com/photos/3584926/pexels-photo-3584926.jpeg?auto=compress&cs=tinysrgb&w=600", "Achievements"),
            new Blog("Vadim Peskov Podcast", "August 2, 2024", "We are excited to share an...", "https://images.pexels.com/photos/1111367/pexels-photo-1111367.jpeg?auto=compress&cs=tinysrgb&w=600", "Podcasts"),
            new Blog("AI Trends in 2024", "October 12, 2024", "Explore the latest in AI...", "https://images.pexels.com/photos/3584931/pexels-photo-3584931.jpeg?auto=compress&cs=tinysrgb&w=600", "Insights"),
            new Blog("New Milestone Reached", "July 15, 2024", "Achieving greatness together...", "https://images.pexels.com/photos/3184416/pexels-photo-3184416.jpeg?auto=compress&cs=tinysrgb&w=400", "Achievements"),
            new Blog("Podcast Episode 10", "June 10, 2024", "The latest podcast episode...", "https://images.pexels.com/photos/840996/pexels-photo-840996.jpeg?auto=compress&cs=tinysrgb&w=400", "Podcasts"),
            new Blog("Exploring Web3", "May 22, 2024", "A deep dive into Web3 trends...", "https://images.pexels.com/photos/185576/pexels-photo-185576.jpeg?auto=compress&cs=tinysrgb&w=400", "Insights"),
            new Blog("Celebrating 10 Years", "April 10, 2024", "A look back at our journey...", "https://images.pexels.com/photos/577210/pexels-photo-577210.jpeg?auto=compress&cs=tinysrgb&w=400", "Achievements"),
            new Blog("Innovative Podcast Series", "March 15, 2024", "Discussing tech innovations...", "https://images.pexels.com/photos/1226398/pexels-photo-1226398.jpeg?auto=compress&cs=tinysrgb&w=400", "Podcasts"),
        };
    }

    protected void FilterBlogs(object sender, EventArgs e)
    {
        string category = ((System.Web.UI.WebControls.Button)sender).CommandArgument;
        LoadBlogs(category);
    }

    private void LoadBlogs(string category)
    {
        var blogs = FetchBlogs();

        List<Blog> filteredBlogs = category == "All"
            ? blogs
            : blogs.Where(b => b.Category.Equals(category, StringComparison.OrdinalIgnoreCase)).ToList();

        if (filteredBlogs.Count == 0)
        {
            filteredBlogs.Add(new Blog("No Blogs Found", "", "Try selecting a different category.", "", "Information"));
        }

        // Group blogs into sets of 3 for the carousel
        var groupedBlogs = filteredBlogs
            .Select((blog, index) => new { Blog = blog, Index = index })
            .GroupBy(x => x.Index / 3)
            .Select(g => g.Select(x => x.Blog).ToList())
            .ToList();

        RepeaterBlogs.DataSource = groupedBlogs;
        RepeaterBlogs.DataBind();
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        // Enable TLS 1.2 for secure communication
        ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;

        // Web3Forms API details
        string apiUrl = "https://api.web3forms.com/submit";
        string accessKey = "7996a4fb-f2d8-4fbc-93e3-a16484a69fdb";

        // Form data from user inputs
        string firstName = txtFirstName.Text.Trim();
        string lastName = txtLastName.Text.Trim();
        string company = txtCompany.Text.Trim();
        string email = txtEmail.Text.Trim();
        string phone = txtPhone.Text.Trim();
        string message = txtMessage.Text.Trim();

        // Prepare POST data
        string postData = string.Format(
            "access_key={0}&first_name={1}&last_name={2}&company={3}&email={4}&phone={5}&message={6}",
            accessKey, firstName, lastName, company, email, phone, message);

        try
        {
            // Create HTTP request for sending form data
            HttpWebRequest request = (HttpWebRequest)WebRequest.Create(apiUrl);
            request.Method = "POST";
            request.ContentType = "application/x-www-form-urlencoded";

            byte[] byteArray = Encoding.UTF8.GetBytes(postData);
            request.ContentLength = byteArray.Length;

            using (Stream dataStream = request.GetRequestStream())
            {
                dataStream.Write(byteArray, 0, byteArray.Length);
            }

            // Get and process the response
            using (HttpWebResponse response = (HttpWebResponse)request.GetResponse())
            {
                using (StreamReader reader = new StreamReader(response.GetResponseStream()))
                {
                    string result = reader.ReadToEnd();
                    // Show success message in the label
                    lblStatus.Text = "Message sent successfully!";
                    lblStatus.Style["display"] = "block";  // Make the message visible
                }
            }
        }
        catch (Exception ex)
        {
            // Display error message if an exception occurs
            lblStatus.Text = "An error occurred: " + ex.Message;
            lblStatus.Style["display"] = "block";
        }

        string script = "alert('Form submitted successfully!');";
        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);

        string hideScript = "setTimeout(function(){ document.getElementById('" + lblStatus.ClientID + "').style.display = 'none'; }, 5000);";
        ScriptManager.RegisterStartupScript(this, this.GetType(), "HideSuccessMessage", hideScript, true);

    }






    private void BindCards()
    {
        var cardsData = new List<Card>
        {
            new Card
            {
                Title = "Multiverse",
                TechStack = new List<string> { "Edtech", "Training", "SaaS" },
                Description = "At BNSL, we proudly delivered the Multiverse project, utilizing cutting-edge Edtech, Training, and SaaS technologies to revolutionize how education and training are delivered. We designed a scalable, user-friendly platform that empowered learners and organizations to access top-tier educational resources and training materials. By leveraging Edtech solutions, we ensured the platform offered interactive learning experiences and seamless integration with various educational tools. The SaaS architecture provided flexibility, allowing Multiverse to scale effortlessly as more users and courses were added. Our training solutions enabled efficient course delivery and management, enhancing the learning process and helping organizations improve workforce skills. The result was a powerful platform that not only streamlined education and training but also provided measurable growth in user engagement, making Multiverse a leading solution in the Edtech space.",
                Review = "Diffco supplied us with the skilled engineers we needed to meet our ambitious goals.",
                UserName = "Razvan Spatariu",
                Designation = "Senior Software Engineering Manager at Multiverse",
                UserImageUrl =  "img/author1.jpg",
                RightImageUrl = "https://img.freepik.com/free-photo/woman-wearing-virtual-reality-simulator_23-2148910260.jpg?ga=GA1.1.833498856.1735231037&semt=ais_hybrid"
            },
            new Card
            {
                Title = "TechCorp",
                TechStack = new List<string> { "Fintech", "AI", "Cloud" },
                Description = "At BNSL, we successfully delivered the TechCorp project by integrating advanced Fintech, AI, and Cloud technologies to create a powerful and scalable solution for our client. Our team carefully designed a secure and efficient platform that streamlined financial transactions, utilizing cutting-edge fintech tools to improve payment processing and security. By embedding AI-driven algorithms, we enabled TechCorp to offer personalized experiences, predictive insights, and automated features that enhanced customer engagement and decision-making. Additionally, we built a robust cloud infrastructure that ensured seamless scalability, real-time data access, and flexibility as TechCorp's needs grew. The result was a transformative platform that not only optimized internal processes but also elevated the customer experience, positioning TechCorp for sustained growth in a competitive market.",
                Review = "The solutions provided were top-notch and exceeded our expectations.",
                UserName = "Jane Doe",
                Designation = "CTO at TechCorp",
                UserImageUrl = "img/author1.jpg",
                RightImageUrl = "https://img.freepik.com/free-photo/woman-wearing-virtual-reality-simulator_23-2148910260.jpg?ga=GA1.1.833498856.1735231037&semt=ais_hybrid"
            },
            new Card
            {
                Title = "EduPlus",
                TechStack = new List<string> { "Edtech", "Mobile Apps" },
                Description = "At BNSL, we had the opportunity to work on the EduPlus project, where we combined the power of Edtech and Mobile Apps to create an innovative solution aimed at enhancing the learning experience. Our team developed a cutting-edge mobile app that provided students with easy access to educational content, interactive features, and real-time updates, making learning more accessible and engaging. Leveraging Edtech tools, we integrated personalized learning paths and interactive resources to foster better engagement and knowledge retention. The mobile app was designed to be intuitive and user-friendly, ensuring that students could seamlessly access course materials and track their progress. The result was a dynamic learning platform that empowered users to take charge of their education anytime, anywhere, driving improved student engagement and performance.",
                Review = "The app has been revolutionary for our platform.",
                UserName = "John Smith",
                Designation = "Product Manager at EduPlus",
                UserImageUrl = "img/author2.jpg",
                RightImageUrl = "https://img.freepik.com/free-photo/woman-wearing-virtual-reality-simulator_23-2148910260.jpg?ga=GA1.1.833498856.1735231037&semt=ais_hybrid"
            },
            new Card
            {
                Title = "Healthify",
                TechStack = new List<string> { "Healthcare", "IoT", "Data Analytics" },
                Description = "At BNSL, we embarked on the Healthify project to create a comprehensive solution that blends Healthcare, IoT, and Data Analytics to revolutionize patient care and health management. Our team developed an advanced platform that integrates IoT-enabled devices to monitor and collect real-time health data, which is then analyzed using powerful data analytics tools. This allowed healthcare providers to gain deeper insights into patient health trends, optimize treatment plans, and improve overall care efficiency. By leveraging IoT technology, we ensured seamless connectivity between devices, making it easy for patients and healthcare professionals to stay connected. The use of data analytics further empowered healthcare providers with actionable insights, enhancing decision-making and patient outcomes. The result was a cutting-edge healthcare solution that enabled proactive health management and improved the quality of care for patients..",
                Review = "Their solutions have transformed the way we analyze patient data.",
                UserName = "Sarah Connor",
                Designation = "Director of Operations at Healthify",
                UserImageUrl = "img/author3.jpg",
                RightImageUrl = "https://img.freepik.com/free-photo/woman-wearing-virtual-reality-simulator_23-2148910260.jpg?ga=GA1.1.833498856.1735231037&semt=ais_hybrid"
            }
        };

        RepeaterCards.DataSource = cardsData;
        RepeaterCards.DataBind();
    }

    public class Card
    {
        public string Title { get; set; }
        public List<string> TechStack { get; set; }
        public string Description { get; set; }
        public string Review { get; set; }
        public string UserName { get; set; }
        public string Designation { get; set; }
        public string UserImageUrl { get; set; }
        public string RightImageUrl { get; set; }
    }
    public class Review
    {
        public string ReviewText { get; set; }
        public string ProfileImage { get; set; }
        public string AuthorName { get; set; }
        public string AuthorRole { get; set; }
    }
    public class Blog
    {
        public string Title { get; set; }
        public string Date { get; set; }
        public string Description { get; set; }
        public string Image { get; set; }
        public string Category { get; set; }

        public Blog(string title, string date, string description, string image, string category)
        {
            Title = title;
            Date = date;
            Description = description;
            Image = image;
            Category = category;
        }
    }
}

