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


public partial class AboutUs : System.Web.UI.Page
{
     protected void Page_Load(object sender, EventArgs e)
        {
           
        }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        // Validate the form
        if (Page.IsValid)
        {
            try
            {
                // Enable TLS 1.2
                ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;

                // Web3Forms API details
                string apiUrl = "https://api.web3forms.com/submit";
                string accessKey = "7996a4fb-f2d8-4fbc-93e3-a16484a69fdb";

                // Collect form data
                string name = txtName.Text.Trim();
                string email = txtEmail.Text.Trim();
                string phone = txtPhone.Text.Trim();
                string project = txtProject.Text.Trim();
                string message = txtMessage.Text.Trim();

                // Prepare POST data, using a fixed subject "BNSL_MAIN_WEBSITE" for the email
                string postData = "access_key=" + accessKey + "&name=" + name + "&email=" + email + "&phone=" + phone + "&project=" + project + "&subject=BNSL_MAIN_WEBSITE&message=" + message;

                // Send HTTP POST request
                HttpWebRequest request = (HttpWebRequest)WebRequest.Create(apiUrl);
                request.Method = "POST";
                request.ContentType = "application/x-www-form-urlencoded";

                byte[] byteArray = Encoding.UTF8.GetBytes(postData);
                request.ContentLength = byteArray.Length;

                using (Stream dataStream = request.GetRequestStream())
                {
                    dataStream.Write(byteArray, 0, byteArray.Length);
                }

                using (HttpWebResponse response = (HttpWebResponse)request.GetResponse())
                {
                    using (StreamReader reader = new StreamReader(response.GetResponseStream()))
                    {
                        string result = reader.ReadToEnd();
                        lblStatus.Text = "Message sent successfully!";
                        lblStatus.Visible = true;

                        // Reset the form fields after successful submission
                        ResetForm();
                    }
                }
            }
            catch (Exception ex)
            {
                lblError.Text = "An error occurred: " + ex.Message;
                lblError.Visible = true;
            }
        }
        else
        {
            // Handle the case when the form is not valid
            lblError.Text = "Please fill in all required fields correctly.";
            lblError.Visible = true;
        }
    }

    private void ResetForm()
    {
        // Reset the form fields
        txtName.Text = "";
        txtEmail.Text = "";
        txtPhone.Text = "";
        txtProject.Text = "";
        txtMessage.Text = "";

        
    }
}
    

