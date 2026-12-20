<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="adminhome.aspx.cs" Inherits="TEMPLATE.adminhome" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 284px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td class="auto-style1">
                <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">
                <asp:LinkButton ID="LinkButton1" runat="server" PostBackUrl="~/product.aspx">Add product</asp:LinkButton>
            </td>
            <td>
                <asp:LinkButton ID="LinkButton3" runat="server" PostBackUrl="~/viewproduct.aspx">viewproduct</asp:LinkButton>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">
                <asp:LinkButton ID="LinkButton2" runat="server" PostBackUrl="~/category.aspx">Add category</asp:LinkButton>
            </td>
            <td>
                <asp:LinkButton ID="LinkButton4" runat="server" PostBackUrl="~/viewcategory.aspx">viewcategory</asp:LinkButton>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>--%>



<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="adminhome.aspx.cs" Inherits="TEMPLATE.adminhome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        .auto-style1 {
            width: 284px;
        }

        .admin-table {
            width: 90%;
            margin: 60px auto;
            border-collapse: separate;
            border-spacing: 18px;
            background: #ffffff;
            padding: 30px;
            border: 1px solid #eadbd7;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(80, 50, 40, 0.07);
            font-family: 'Montserrat', sans-serif;
        }

        .admin-table td {
            padding: 18px;
            text-align: center;
        }

        .admin-table .welcome-label {
            display: block;
            color: #75483f;
            font-size: 24px;
            font-weight: 600;
            padding: 20px;
            text-align: center;
        }

        .admin-table a {
            display: block;
            padding: 18px 12px;
            background: #fcf8f7;
            border: 1px solid #e5c9c3;
            border-radius: 8px;
            color: #75483f;
            font-size: 15px;
            font-weight: 600;
            text-decoration: none;
            transition: 0.3s ease;
        }

        .admin-table a:hover {
            background: #9f655c;
            color: #ffffff;
            border-color: #9f655c;
            text-decoration: none;
        }

    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <table class="admin-table">

        <tr>
            <td colspan="2">
                <asp:Label ID="Label1" runat="server"
                    Text="WELCOME"
                    CssClass="welcome-label">
                </asp:Label>
            </td>
        </tr>

        <tr>
            <td class="auto-style1">
                <asp:LinkButton ID="LinkButton1" runat="server"
                    PostBackUrl="~/product.aspx">Add Product</asp:LinkButton>
            </td>

            <td>
                <asp:LinkButton ID="LinkButton3" runat="server"
                    PostBackUrl="~/viewproduct.aspx">View Products</asp:LinkButton>
            </td>
        </tr>

        <tr>
            <td class="auto-style1">
                <asp:LinkButton ID="LinkButton2" runat="server"
                    PostBackUrl="~/category.aspx">Add Category</asp:LinkButton>
            </td>

            <td>
                <asp:LinkButton ID="LinkButton4" runat="server"
                    PostBackUrl="~/viewcategory.aspx">View Categories</asp:LinkButton>
            </td>
        </tr>

    </table>

</asp:Content>







