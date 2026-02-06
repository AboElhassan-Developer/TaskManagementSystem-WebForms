<%@ Page Title="Follow-up Tasks" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="FollowUpTasks.aspx.cs" Inherits="TaskManagementSystem.FollowUpTasks" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
      
       .page-title {
            font-size: 28px;
            color: #333;
            margin-bottom: 30px;
            font-weight: 600;
        }

        .search-panel {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }

        .search-row {
            display: grid;
            grid-template-columns: 1fr 1fr auto;
            gap: 20px;
            align-items: end;
        }

        .form-group {
            margin-bottom: 0;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 500;
        }

        .form-control {
            width: 100%;
            padding: 10px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 5px;
            font-size: 14px;
        }

        .btn {
            padding: 10px 25px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s;
        }

        .btn-primary {
            background: #667eea;
            color: white;
        }

        .btn-primary:hover {
            background: #5568d3;
        }

        .btn-success {
            background: #48bb78;
            color: white;
            text-decoration: none;
            display: inline-block;
        }

        .btn-success:hover {
            background: #38a169;
        }

        .tasks-grid {
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            overflow: hidden;
        }

        .grid-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px 20px;
            font-weight: 600;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .task-item {
            padding: 20px;
            border-bottom: 1px solid #f0f0f0;
            transition: background 0.3s;
        }

        .task-item:hover {
            background: #f8f9fa;
        }

        .task-item:last-child {
            border-bottom: none;
        }

        .task-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
        }

        .task-title {
            font-size: 18px;
            font-weight: 600;
            color: #333;
        }

        .task-id {
            color: #666;
            font-size: 14px;
        }

        .task-info {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 15px;
            margin-top: 10px;
        }

        .info-item {
            font-size: 14px;
            color: #666;
        }

        .info-label {
            font-weight: 500;
            color: #333;
        }

        .status-badge {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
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

        .btn-link {
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
        }

        .btn-link:hover {
            text-decoration: underline;
        }

        .no-records {
            text-align: center;
            padding: 40px;
            color: #999;
            font-size: 16px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
  

    <!-- Page Header -->
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
        <h1 class="page-title">📊 Follow-up Tasks</h1>
        <asp:HyperLink ID="lnkCreateTask" runat="server" NavigateUrl="~/Pages/CreateTask.aspx" CssClass="btn btn-success">
            ➕ Create New Task
        </asp:HyperLink>
    </div>

    <!-- Search Panel -->
    <div class="search-panel">
        <div class="search-row">
            <div class="form-group">
                <label>Assigned To</label>
                <asp:DropDownList ID="ddlAssignedTo" runat="server" CssClass="form-control">
                    <asp:ListItem Value="0" Text="-- All Members --"></asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="form-group">
                <label>Status</label>
                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                    <asp:ListItem Value="" Text="-- All Status --"></asp:ListItem>
                    <asp:ListItem Value="New" Text="New"></asp:ListItem>
                    <asp:ListItem Value="InProgress" Text="In Progress"></asp:ListItem>
                    <asp:ListItem Value="Completed" Text="Completed"></asp:ListItem>
                </asp:DropDownList>
            </div>

            <div>
                <asp:Button ID="btnSearch" runat="server" Text="🔍 Search" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
            </div>
        </div>
    </div>

    <!-- Tasks Grid -->
    <div class="tasks-grid">
        <div class="grid-header">
            <span>Search Results</span>
            <span>Total: <asp:Label ID="lblTotalTasks" runat="server" Text="0"></asp:Label> tasks</span>
        </div>
        
        <asp:Repeater ID="rptTasks" runat="server">
            <ItemTemplate>
                <div class="task-item">
                    <div class="task-header">
                        <div>
                            <div class="task-title"><%# Eval("Title") %></div>
                            <div class="task-id">Task ID: #<%# Eval("TaskId") %></div>
                        </div>
                        <span class='status-badge status-<%# Eval("Status").ToString().ToLower() %>'>
                            <%# Eval("Status") %>
                        </span>
                    </div>
                    
                    <div class="task-info">
                        <div class="info-item">
                            <span class="info-label">Assigned To:</span> <%# Eval("AssignedToUser.FullName") %>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Created:</span> <%# Eval("CreatedDate", "{0:dd MMM yyyy}") %>
                        </div>
                        <div class="info-item">
                            <a href='TaskDetails.aspx?id=<%# Eval("TaskId") %>' class="btn-link">View Details →</a>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>

        <asp:Panel ID="pnlNoRecords" runat="server" CssClass="no-records" Visible="false">
            <p>📭 No tasks found matching your search criteria.</p>
        </asp:Panel>
    </div>
</asp:Content>