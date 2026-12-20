<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="viewproductMP.aspx.cs" Inherits="TEMPLATE.viewproductMP" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 148px;
        }
        .auto-style2 {
            width: 148px;
            height: 32px;
        }
        .auto-style3 {
            height: 32px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>
                <asp:Label ID="Label1" runat="server" Text="Our Products"></asp:Label>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>
                <asp:Label ID="Label2" runat="server" Text="DISCOVER YOUR FAVOURITE COLLECTION"></asp:Label>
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
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>
                <asp:DataList ID="DataList1" runat="server"
                    OnItemCommand="DataList1_ItemCommand" OnSelectedIndexChanged="DataList1_SelectedIndexChanged" CssClass="auto-style4">
                    <ItemTemplate>
                        <asp:Image ID="Image1" runat="server" Height="290px" ImageUrl='<%# Eval("pro_image") %>' Width="237px" />
                        <asp:Label ID="Label3" runat="server" Text='<%# Eval("pro_name") %>'></asp:Label>
                        &nbsp;&nbsp;&nbsp;
                        <asp:Label ID="Label4" runat="server" Text='<%# Eval("pro_desc") %>'></asp:Label>
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        <asp:Label ID="Label5" runat="server" Text='<%# Eval("pro_price") %>'></asp:Label>
                        <asp:Button ID="Button1" runat="server" CommandArgument='<%# Eval("product_id") %>' CommandName="addtocart" OnClick="Button1_Click" Text="Add to Cart" />
                    </ItemTemplate>
                </asp:DataList>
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
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2"></td>
            <td class="auto-style3"></td>
            <td class="auto-style3"></td>
            <td class="auto-style3"></td>
            <td class="auto-style3"></td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>  --%>



<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="viewproductMP.aspx.cs" Inherits="TEMPLATE.viewproductMP" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        /* Main page */
        .vp-page {
            background: #f8f6f4;
            min-height: 650px;
            padding: 55px 25px 70px;
            font-family: 'DM Sans', Arial, sans-serif;
        }

        /* Heading */
        .vp-heading {
            text-align: center;
            margin-bottom: 42px;
        }

        .vp-heading h2 {
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 38px;
            font-weight: 600;
            color: #392d33;
            margin: 0 0 12px 0;
        }

        .vp-heading p {
            color: #987c83;
            font-size: 12px;
            letter-spacing: 3px;
            margin: 0;
        }

        .vp-line {
            width: 55px;
            height: 2px;
            background: #a16b79;
            margin: 20px auto 0;
        }

        /* Product list */
        .vp-list {
            width: 100%;
            max-width: 1100px;
            margin: 0 auto;
            border-collapse: separate;
            border-spacing: 22px 20px;
        }

        .vp-list td {
            vertical-align: top;
            text-align: center;
        }

        .vp-item {
            width: 270px;
            background: #ffffff;
            border: 1px solid #eee6e4;
            border-radius: 8px;
            overflow: hidden;
            padding-bottom: 24px;
            box-shadow: 0 6px 22px rgba(55, 39, 45, 0.07);
            transition: all 0.3s ease;
        }

        .vp-item:hover {
            box-shadow: 0 12px 28px rgba(55, 39, 45, 0.13);
            transform: translateY(-4px);
        }

        /* Product image */
        .vp-image {
            width: 100%;
            height: 350px;
            object-fit: cover;
            display: block;
        }

        /* Product name */
        .vp-name {
            display: block;
            color: #44343b;
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 21px;
            font-weight: 600;
            margin: 19px 12px 9px;
        }

        /* Description */
        .vp-description {
            display: block;
            color: #887b7d;
            font-size: 13px;
            line-height: 1.7;
            padding: 0 18px;
            min-height: 43px;
        }

        /* Price */
        .vp-price {
            display: block;
            color: #965c70;
            font-size: 21px;
            font-weight: 600;
            margin: 16px 0;
        }

        /* Add to cart button */
        .vp-button {
            background: #895467;
            color: #ffffff;
            border: none;
            border-radius: 3px;
            padding: 12px 28px;
            font-size: 12px;
            font-weight: 600;
            letter-spacing: 1.5px;
            cursor: pointer;
        }

        .vp-button:hover {
            background: #543847;
        }

        @media screen and (max-width: 768px) {
            .vp-page {
                padding: 35px 10px;
            }

            .vp-heading h2 {
                font-size: 30px;
            }

            .vp-list {
                border-spacing: 8px;
            }

            .vp-item {
                width: 220px;
            }

            .vp-image {
                height: 230px;
            }
        }

    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="vp-page">

        <div class="vp-heading">

            <h2>Our Products</h2>

            <p>DISCOVER YOUR FAVOURITE COLLECTION</p>

            <div class="vp-line"></div>

        </div>


        <asp:DataList ID="DataList1" runat="server"
            RepeatColumns="3"
            RepeatDirection="Horizontal"
            RepeatLayout="Table"
            CssClass="vp-list"
            OnItemCommand="DataList1_ItemCommand"
            OnSelectedIndexChanged="DataList1_SelectedIndexChanged">

            <ItemStyle VerticalAlign="Top" />

            <ItemTemplate>

                <div class="vp-item">

                    <asp:Image ID="Image1" runat="server"
                        CssClass="vp-image"
                        ImageUrl='<%# Eval("pro_image") %>' />

                    <asp:Label ID="Label3" runat="server"
                        CssClass="vp-name"
                        Text='<%# Eval("pro_name") %>'>
                    </asp:Label>

                    <asp:Label ID="Label4" runat="server"
                        CssClass="vp-description"
                        Text='<%# Eval("pro_desc") %>'>
                    </asp:Label>

                    <asp:Label ID="Label5" runat="server"
                        CssClass="vp-price"
                        Text='<%# "₹ " + Eval("pro_price").ToString() %>'>
                    </asp:Label>

                    <asp:Button ID="Button1" runat="server"
                        CssClass="vp-button"
                        Text="ADD TO CART"
                        CommandName="addtocart"
                        CommandArgument='<%# Eval("product_id") %>' />

                </div>

            </ItemTemplate>

        </asp:DataList>

    </div>

</asp:Content>



