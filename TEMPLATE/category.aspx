<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="category.aspx.cs" Inherits="TEMPLATE.category" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
    <tr>
        <td>
            <asp:Label ID="Label1" runat="server" Text="Category Name"></asp:Label>
        </td>
        <td>
            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>
            <asp:Label ID="Label2" runat="server" Text="Category Description"></asp:Label>
        </td>
        <td>
            <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>
            <asp:Label ID="Label3" runat="server" Text="Category Image"></asp:Label>
        </td>
        <td>
            <asp:FileUpload ID="FileUpload1" runat="server" />
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Add Category" />
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>
            <asp:Label ID="Label4" runat="server" Text="Label"></asp:Label>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
</table>
</asp:Content>--%>




<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="category.aspx.cs" Inherits="TEMPLATE.category" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        .category-page {
            background: #f8f5f3;
            padding: 55px 20px;
            min-height: 550px;
            font-family: 'Montserrat', sans-serif;
        }

        .category-card {
            max-width: 750px;
            margin: auto;
            background: #ffffff;
            padding: 35px 45px;
            border: 1px solid #eadbd7;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(80, 50, 40, 0.07);
        }

        .category-heading {
            text-align: center;
            color: #352d2b;
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 30px;
            letter-spacing: 1px;
        }

        .category-heading span {
            color: #9f655c;
        }

        .category-form {
            width: 100%;
            border-collapse: collapse;
        }

        .category-form td {
            padding: 15px 10px;
            vertical-align: middle;
        }

        .category-form td:first-child {
            width: 35%;
        }

        .category-form td:nth-child(2) {
            width: 65%;
        }

        .category-form label {
            color: #514541;
            font-size: 14px;
            font-weight: 600;
        }

        .category-form input[type=text] {
            width: 100%;
            padding: 11px 13px;
            border: 1px solid #e2cbc6;
            border-radius: 6px;
            background: #fffdfc;
            color: #514541;
            font-family: 'Montserrat', sans-serif;
            font-size: 13px;
            box-sizing: border-box;
        }

        .category-form input[type=file] {
            width: 100%;
            color: #75483f;
            font-size: 13px;
        }

        .category-form input:focus {
            outline: none;
            border-color: #9f655c;
        }

        .category-button {
            background: #9f655c;
            color: #ffffff;
            border: none;
            border-radius: 6px;
            padding: 13px 30px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s ease;
        }

        .category-button:hover {
            background: #75483f;
        }

        .category-message {
            color: #75483f;
            font-size: 14px;
            font-weight: 600;
        }

        @media screen and (max-width: 600px) {
            .category-card {
                padding: 22px 15px;
            }

            .category-form td {
                display: block;
                width: 100% !important;
                box-sizing: border-box;
            }
        }

    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="category-page">

        <div class="category-card">

            <h2 class="category-heading">
                ADD <span>CATEGORY</span>
            </h2>

            <table class="category-form">

                <tr>
                    <td>
                        <asp:Label ID="Label1" runat="server" Text="Category Name"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text="Category Description"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Label ID="Label3" runat="server" Text="Category Image"></asp:Label>
                    </td>
                    <td>
                        <asp:FileUpload ID="FileUpload1" runat="server" />
                    </td>
                </tr>

                <tr>
                    <td></td>
                    <td>
                        <asp:Button ID="Button1" runat="server"
                            OnClick="Button1_Click"
                            Text="Add Category"
                            CssClass="category-button" />
                    </td>
                </tr>

                <tr>
                    <td></td>
                    <td>
                        <asp:Label ID="Label4" runat="server"
                            Text=""
                             Visible="false"
                            CssClass="category-message">
                        </asp:Label>
                    </td>
                </tr>

            </table>

        </div>

    </div>

</asp:Content>

