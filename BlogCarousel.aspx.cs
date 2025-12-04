using System;
using System.Collections.Generic;
using System.Linq;

public partial class BlogCarousel : System.Web.UI.Page
{
    // Simulate dynamic blog data fetching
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

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadBlogs("All");
        }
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
