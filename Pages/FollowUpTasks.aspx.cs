using System;
using System.Linq;
using System.Web.UI.WebControls;
using TaskManagementSystem.Models;

namespace TaskManagementSystem
{
    public partial class FollowUpTasks : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
           
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (Session["Role"]?.ToString() != "Admin")
            {
                Response.Redirect("MyTasks.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadMembers();
                LoadTasks();
            }
        }

        private void LoadMembers()
        {
            using (var context = new TaskManagementContext())
            {
                var members = context.Users
                    .Where(u => u.Role == "Member")
                    .OrderBy(u => u.FullName)
                    .ToList();

                ddlAssignedTo.Items.Clear();
                ddlAssignedTo.Items.Add(new ListItem("-- All Members --", "0"));

                foreach (var member in members)
                {
                    ddlAssignedTo.Items.Add(new ListItem(member.FullName, member.UserId.ToString()));
                }
            }
        }

        private void LoadTasks()
        {
            using (var context = new TaskManagementContext())
            {
                var query = context.Tasks
                    .Include("AssignedToUser")
                    .Include("CreatedByUser")
                    .AsQueryable();

                int assignedTo = Convert.ToInt32(ddlAssignedTo.SelectedValue);
                if (assignedTo > 0)
                {
                    query = query.Where(t => t.AssignedTo == assignedTo);
                }

                string status = ddlStatus.SelectedValue;
                if (!string.IsNullOrEmpty(status))
                {
                    query = query.Where(t => t.Status == status);
                }

                var tasks = query.OrderByDescending(t => t.CreatedDate).ToList();

                lblTotalTasks.Text = tasks.Count.ToString();

                if (tasks.Any())
                {
                    rptTasks.DataSource = tasks;
                    rptTasks.DataBind();
                    pnlNoRecords.Visible = false;
                }
                else
                {
                    rptTasks.DataSource = null;
                    rptTasks.DataBind();
                    pnlNoRecords.Visible = true;
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadTasks();
        }
    }
}