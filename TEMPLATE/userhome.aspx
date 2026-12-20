<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="userhome.aspx.cs" Inherits="TEMPLATE.userhome" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            height: 32px;
        }
        .auto-style2 {
            width: 559px;
        }
        .auto-style3 {
            height: 32px;
            width: 559px;
        }
        .auto-style4 {
            width: 183px;
        }
        .auto-style5 {
            height: 32px;
            width: 183px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style2">
                <asp:Label ID="Label1" runat="server" Text="Welcome to Violet Online Shop"></asp:Label>
            </td>
            <td>&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1"></td>
            <td class="auto-style3">
                <asp:Label ID="Label2" runat="server" Text="Explore our categories and discover your favourite products."></asp:Label>
            </td>
            <td class="auto-style1"></td>
            <td class="auto-style5"></td>
            <td class="auto-style1"></td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style2">
                <asp:DataList ID="DataList1" runat="server" RepeatColumns="3" RepeatDirection="Horizontal" Width="100%">
                    <ItemTemplate>
                         <asp:ImageButton ID="ImageButton1" runat="server" Height="256px" ImageUrl='<%# Eval("cate_image") %>' Width="346px" />

    <br />

    <asp:Label ID="Label3" runat="server"
        Text='<%# Eval("cate_name") %>'>
    </asp:Label>
                    </ItemTemplate>
                </asp:DataList>
            </td>
            <td>&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>--%>





<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="userhome.aspx.cs" Inherits="TEMPLATE.userhome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        .user-home {
            background: #faf9f7;
            padding: 55px 6%;
            min-height: 650px;
        }

        .welcome-section {
            text-align: center;
            padding: 55px 20px;
            background: linear-gradient(135deg, #302b29, #884d5b);
            border-radius: 12px;
            margin-bottom: 55px;
            color: white;
        }

        .welcome-title {
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 38px;
            font-weight: 600;
            color: white;
            margin-bottom: 15px;
        }

        .welcome-subtitle {
            font-family: 'DM Sans', Arial, sans-serif;
            font-size: 16px;
            color: #f4e9e9;
            letter-spacing: 0.5px;
        }

        .category-heading {
            text-align: center;
            margin-bottom: 35px;
        }

        .category-heading h2 {
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 32px;
            color: #302b29;
            margin-bottom: 10px;
        }

        .category-heading p {
            font-family: 'DM Sans', Arial, sans-serif;
            color: #77706d;
            font-size: 15px;
        }

        .category-list {
            width: 100%;
            border-collapse: separate;
            border-spacing: 22px;
        }

        .category-card {
            text-align: center;
            background: white;
            padding: 15px 15px 22px 15px;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(48,43,41,0.08);
            vertical-align: top;
        }

        .category-image {
            width: 100%;
            height: 420px;
            object-fit: cover;
            border-radius: 3px;
            border: none;
            cursor: pointer;
        }

        .category-name {
            display: block;
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 21px;
            font-weight: bold;
            color: #884d5b;
            margin-top: 15px;
            text-align: center;
        }

        .category-card:hover {
            box-shadow: 0 9px 25px rgba(48,43,41,0.16);
        }

        @media screen and (max-width: 768px) {
            .user-home {
                padding: 30px 3%;
            }

            .welcome-title {
                font-size: 28px;
            }

            .category-heading h2 {
                font-size: 26px;
            }

            .category-image {
                height: 180px;
            }
        }

    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="user-home">

        <div class="welcome-section">

            <asp:Label ID="Label1" runat="server"
                Text="Welcome to Violet Online Shop"
                CssClass="welcome-title">
            </asp:Label>

            <br />

            <asp:Label ID="Label2" runat="server"
                Text="Explore our categories and discover your favourite products."
                CssClass="welcome-subtitle">
            </asp:Label>

        </div>


        <div class="category-heading">

            <h2>Explore Our Collections</h2>

            <p>Discover styles that make every moment special.</p>

        </div>


        <asp:DataList ID="DataList1" runat="server"
            RepeatColumns="3"
            RepeatDirection="Horizontal"
            Width="100%"
            CssClass="category-list">

            <ItemStyle CssClass="category-card" />

            <ItemTemplate>

                <asp:ImageButton ID="ImageButton1" runat="server"
                    ImageUrl='<%# Eval("cate_image") %>'
                    CssClass="category-image"
                    CommandArgument='<%# Eval("cate_id") %>'
                    OnCommand="ImageButton1_Command"
                    AlternateText="View Category" />

                <asp:Label ID="Label3" runat="server"
                    Text='<%# Eval("cate_name") %>'
                    CssClass="category-name">
                </asp:Label>

            </ItemTemplate>

        </asp:DataList>

    </div>

</asp:Content>
