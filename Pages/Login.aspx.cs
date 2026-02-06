using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using TaskManagementSystem.Models;

namespace TaskManagementSystem
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Session["UserId"] != null)
            {
                RedirectToHomePage();
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUserName.Text.Trim();
            string password = txtPassword.Text.Trim();

           
            string hashedPassword = HashPassword(password);

            using (var context = new TaskManagementContext())
            {
                var user = context.Users.FirstOrDefault(u =>
                    u.UserName == username && u.Password == hashedPassword);

                if (user != null)
                {
                    
                    Session["UserId"] = user.UserId;
                    Session["UserName"] = user.UserName;
                    Session["FullName"] = user.FullName;
                    Session["Role"] = user.Role;

                   
                    RedirectToHomePage();
                }
                else
                {
                    lblError.Text = "❌ Invalid username or password!";
                    lblError.Visible = true;
                }
            }
        }

        private void RedirectToHomePage()
        {
            string role = Session["Role"]?.ToString();

            if (role == "Admin")
            {
                Response.Redirect("FollowUpTasks.aspx");
            }
            else if (role == "Member")
            {
                Response.Redirect("MyTasks.aspx");
            }
        }

        private string HashPassword(string password)
        {
            using (SHA256 sha256 = SHA256.Create())
            {
                byte[] bytes = sha256.ComputeHash(Encoding.UTF8.GetBytes(password));
                StringBuilder builder = new StringBuilder();
                foreach (byte b in bytes)
                {
                    builder.Append(b.ToString("X2"));
                }
                return builder.ToString();
            }
        }

    }
}