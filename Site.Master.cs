using System;
using System.Web.UI;

namespace TaskManagementSystem
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] != null)
            {
                lblUserName.Text = "👤 " + Session["FullName"].ToString();
                btnLogout.Visible = true;
               
            }
            else
            {
               
              
                btnLogout.Visible = false;
            }
        }

      

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}