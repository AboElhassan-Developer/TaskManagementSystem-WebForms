using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TaskManagementSystem
{
    public partial class Error : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["msg"] != null)
            {
                pnlErrorDetails.Visible = true;
                lblErrorDetails.Text = Server.UrlDecode(Request.QueryString["msg"]);
            }
        }
    }
}