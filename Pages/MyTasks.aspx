<%@ Page Title="My Tasks" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MyTasks.aspx.cs" Inherits="TaskManagementSystem.MyTasks" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .page-title {
            font-size: 28px;
            color: #333;
            margin-bottom: 30px;
            font-weight: 600;
        }

        .notification-banner {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 30px;
            box-shadow: 0 4px 15px rgba(245, 87, 108, 0.3);
        }

        .notification-banner h3 {
            margin: 0 0 10px 0;
            font-size: 20px;
        }

        .notification-banner p {
            margin: 5px 0;
            font-size: 14px;
        }

        .tasks-container {
            display: grid;
            gap: 20px;
        }

        .task-card {
            background: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            transition: all 0.3s;
            border-left: 5px solid #667eea;
        }

        .task-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 20px rgba(0,0,0,0.15);
        }

        .task-card.overdue {
            border-left-color: #f56565;
        }

        .task-header {
            display: flex;
            justify-content: space-between;
            align-items: start;
            margin-bottom: 15px;
        }

        .task-title {
            font-size: 20px;
            font-weight: 600;
            color: #333;
            margin-bottom: 5px;
        }

        .task-id {
            color: #999;
            font-size: 13px;
        }

        .status-badge {
            padding: 6px 15px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
        }

        .status-new {
            background: #fed7d7;
            color: #c53030;
        }

        .status-inprogress {
            background: #feebc8;
            color: #c05621;
        }

        .status-completed {
            background: #c6f6d5;
            color: #22543d;
        }

        .task-description {
            color: #666;
            margin: 15px 0;
            line-height: 1.6;
        }

        .task-meta {
            display: flex;
            gap: 30px;
            margin: 15px 0;
            font-size: 14px;
            color: #666;
        }

        .meta-item {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .task-actions {
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #f0f0f0;
        }

        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }

        .btn-primary {
            background: #667eea;
            color: white;
        }

        .btn-primary:hover {
            background: #5568d3;
        }

        .no-tasks {
            text-align: center;
            padding: 60px 20px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .no-tasks-icon {
            font-size: 80px;
            margin-bottom: 20px;
            opacity: 0.3;
        }

        .no-tasks h3 {
            color: #333;
            font-size: 24px;
            margin-bottom: 10px;
        }

        .no-tasks p {
            color: #999;
            font-size: 16px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h1 class="page-title">📝 My Tasks</h1>

    <asp:Panel ID="pnlNotification" runat="server" CssClass="notification-banner" Visible="false">
        <h3>⚠️ Attention Required!</h3>
        <asp:Literal ID="ltNotificationMessage" runat="server"></asp:Literal>
    </asp:Panel>

    <div class="tasks-container">
        <asp:Repeater ID="rptMyTasks" runat="server">
            <ItemTemplate>
                <div class='task-card <%# IsOverdue(Eval("CreatedDate"), Eval("Status").ToString()) ? "overdue" : "" %>'>
                    <div class="task-header">
                        <div>
                            <div class="task-title"><%# Eval("Title") %></div>
                            <div class="task-id">Task #<%# Eval("TaskId") %></div>
                        </div>
                        <span class='status-badge status-<%# Eval("Status").ToString().ToLower() %>'>
                            <%# Eval("Status") %>
                        </span>
                    </div>

                    <div class="task-description">
                        <%# Eval("Description") %>
                    </div>

                    <div class="task-meta">
                        <div class="meta-item">
                            <span>📅</span>
                            <span><strong>Created:</strong> <%# Eval("CreatedDate", "{0:dd MMM yyyy}") %></span>
                        </div>
                        <div class="meta-item">
                            <span>👤</span>
                            <span><strong>Assigned by:</strong> <%# Eval("CreatedByUser.FullName") %></span>
                        </div>
                    </div>

                    <div class="task-actions">
                        <a href='TaskDetails.aspx?id=<%# Eval("TaskId") %>' class="btn btn-primary">
                            View Details & Update Status →
                        </a>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>

        <asp:Panel ID="pnlNoTasks" runat="server" CssClass="no-tasks" Visible="false">
            <div class="no-tasks-icon">📭</div>
            <h3>No Tasks Assigned</h3>
            <p>You don't have any tasks assigned to you at the moment.</p>
        </asp:Panel>
    </div>
</asp:Content>