using System;
using System.IO;
using System.Net;
using System.Text;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Collections.Generic;
using System.Collections.Generic;
using System.Linq;


public partial class Default2 : System.Web.UI.Page
{
    private int BlogsPerPage = 3;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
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
            ProfileImage = "profile1.jpg",
            AuthorName = "Razvan Spatariu",
            AuthorRole = "Sr. Software Engineering Manager at Multiverse"
        },
        new Review
        {
            ReviewText = "The collaboration with Diffco was seamless. They understood our requirements.",
            ProfileImage = "profile2.jpg",
            AuthorName = "Maria Taylor",
            AuthorRole = "Product Manager at TechCorp"
        },
        new Review
        {
            ReviewText = "Diffco's team provided amazing support throughout the project.",
            ProfileImage = "profile3.jpg",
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
                    // Uncomment the line below to show success feedback to the user
                    // lblStatus.Text = "Message sent successfully!";
                }
            }
        }
        catch (Exception ex)
        {
            // Uncomment the line below to show error feedback to the user
            // lblStatus.Text = "An error occurred: " + ex.Message;
        }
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