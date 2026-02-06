using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using TaskManagementSystem.Models;

namespace TaskManagementSystem
{
    public partial class MyTasks : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (Session["Role"]?.ToString() != "Member")
            {
                Response.Redirect("FollowUpTasks.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadMyTasks();
                CheckOverdueTasks();
            }
        }

        private void LoadMyTasks()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (var context = new TaskManagementContext())
            {
                var myTasks = context.Tasks
                    .Include("AssignedToUser")
                    .Include("CreatedByUser")
                    .Where(t => t.AssignedTo == userId)
                    .OrderByDescending(t => t.CreatedDate)
                    .ToList();

                if (myTasks.Any())
                {
                    rptMyTasks.DataSource = myTasks;
                    rptMyTasks.DataBind();
                    pnlNoTasks.Visible = false;
                }
                else
                {
                    pnlNoTasks.Visible = true;
                }
            }
        }

        private void CheckOverdueTasks()
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            DateTime threeDaysAgo = DateTime.Now.AddDays(-3);

            using (var context = new TaskManagementContext())
            {
                var overdueTasks = context.Tasks
                    .Where(t => t.AssignedTo == userId
                             && t.Status == "New"
                             && t.CreatedDate <= threeDaysAgo)
                    .ToList();

                if (overdueTasks.Any())
                {
                    pnlNotification.Visible = true;
                    ltNotificationMessage.Text = $"<p>You have <strong>{overdueTasks.Count}</strong> task(s) assigned more than 3 days ago and still marked as 'New'.</p>";
                }
            }
        }

        protected bool IsOverdue(object createdDate, string status)
        {
            if (status != "New") return false;
            DateTime created = Convert.ToDateTime(createdDate);
            return created <= DateTime.Now.AddDays(-3);
        }
    }
}