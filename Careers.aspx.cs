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

public partial class Careers : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Any initialization code can go here
    }

    protected void btnSubmitApp_Click(object sender, EventArgs e)
    {
        // Enable TLS 1.2 for secure communication
        ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;

        // Web3Forms API details
        string apiUrl = "https://api.web3forms.com/submit";
        string accessKey = "7996a4fb-f2d8-4fbc-93e3-a16484a69fdb";

        // Form data from user inputs
        string position = txtPosition.Value.Trim(); // The position will be passed dynamically from frontend
        string firstName = txtFirstNameApp.Text.Trim();
        string lastName = txtLastNameApp.Text.Trim();
        string email = txtEmailApp.Text.Trim();
        string course = ddlCourse.SelectedValue; // Course dropdown value
        string experience = txtExperienceApp.Text.Trim(); // Optional Experience field
        string resumeUrl = txtResumeLink.Text.Trim(); // Get resume link (Google Drive URL or any file URL)

        // Validate resume URL
        if (string.IsNullOrEmpty(resumeUrl))
        {
            lblStatusApp.Text = "Resume URL is required.";
            lblStatusApp.Style["display"] = "block";
            return;
        }

        // Prepare POST data
        string postData = string.Format(
            "access_key={0}&position={1}&first_name={2}&last_name={3}&email={4}&course={5}&experience={6}&resume_url={7}",
            accessKey, position, firstName, lastName, email, course, experience, resumeUrl);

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
                    lblStatusApp.Text = "Application submitted successfully!";
                    lblStatusApp.Style["display"] = "block";  // Make the message visible
                }
            }
        }
        catch (Exception ex)
        {
            // Display error message if an exception occurs
            lblStatusApp.Text = "An error occurred: " + ex.Message;
            lblStatusApp.Style["display"] = "block";
            return;
        }

        // Clear the form fields
        txtPosition.Value = string.Empty;
        txtFirstNameApp.Text = string.Empty;
        txtLastNameApp.Text = string.Empty;
        txtEmailApp.Text = string.Empty;
        ddlCourse.SelectedIndex = 0;
        txtExperienceApp.Text = string.Empty;
        txtResumeLink.Text = string.Empty;

        // Close the modal using JavaScript
        string closeScript = "document.getElementById('applicationModal').style.display = 'none';";
        ScriptManager.RegisterStartupScript(this, this.GetType(), "CloseModal", closeScript, true);

        // Optional: Display success message using JavaScript alert
        string script = "alert('Application submitted successfully!');";
        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);

        // Hide success message after 5 seconds
        string hideScript = "setTimeout(function(){ document.getElementById('" + lblStatusApp.ClientID + "').style.display = 'none'; }, 5000);";
        ScriptManager.RegisterStartupScript(this, this.GetType(), "HideSuccessMessage", hideScript, true);
    }
}


