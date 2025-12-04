using System;
using System.IO;
using System.Net;
using System.Text;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Collections.Generic;

public partial class ContactForm : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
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
            ReviewText = "Diffco supplied us with the skilled engineers we needed to meet our ambitious goalsDiffco supplied us with the skilled engineers we needed to meet our ambitious goalsDiffco supplied us with the skilled engineers we needed to meet our ambitious goalsDiffco supplied us with the skilled engineers we needed to meet our ambitious goals",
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



    // Review class to hold review data
    public class Review
    {
        public string ReviewText { get; set; }
        public string ProfileImage { get; set; }
        public string AuthorName { get; set; }
        public string AuthorRole { get; set; }
    }
}