<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="product.aspx.cs" Inherits="TEMPLATE.product" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td>
                <asp:Label ID="Label1" runat="server" Text="Product Name"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label2" runat="server" Text="Category"></asp:Label>
            </td>
            <td>
                <asp:DropDownList ID="DropDownList1" runat="server">
                </asp:DropDownList>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label3" runat="server" Text="Description"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label4" runat="server" Text="Price"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label5" runat="server" Text="Stock"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label6" runat="server" Text="Product Image"></asp:Label>
            </td>
            <td>
                <asp:FileUpload ID="FileUpload1" runat="server" />
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label7" runat="server" Text="Preview"></asp:Label>
            </td>
            <td>
                <asp:Image ID="Image1" runat="server" Height="156px" Width="217px" />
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
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Add Product" />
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
                <asp:Label ID="Label8" runat="server" Text="Label"></asp:Label>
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
    </table>
</asp:Content>--%>




<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="product.aspx.cs" Inherits="TEMPLATE.product" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        .product-page {
            background: #f8f5f3;
            padding: 55px 20px;
            min-height: 600px;
            font-family: 'Montserrat', sans-serif;
        }

        .product-card {
            max-width: 750px;
            margin: auto;
            background: #ffffff;
            padding: 35px 45px;
            border: 1px solid #eadbd7;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(80, 50, 40, 0.07);
        }

        .product-heading {
            text-align: center;
            color: #352d2b;
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 30px;
            letter-spacing: 1px;
        }

        .product-heading span {
            color: #9f655c;
        }

        .product-form {
            width: 100%;
            border-collapse: collapse;
        }

        .product-form td {
            padding: 12px 10px;
            vertical-align: middle;
        }

        .product-form td:first-child {
            width: 35%;
        }

        .product-form td:nth-child(2) {
            width: 65%;
        }

        .product-form label {
            color: #514541;
            font-size: 14px;
            font-weight: 600;
        }

        .product-form input[type=text],
        .product-form select {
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

        .product-form input[type=file] {
            width: 100%;
            color: #75483f;
            font-size: 13px;
        }

        .product-form input:focus,
        .product-form select:focus {
            outline: none;
            border-color: #9f655c;
        }

        .product-preview {
            width: 280px !important;
    height: 320px !important;
    object-fit: contain;
    border: 1px solid #eadbd7;
    border-radius: 8px;
    padding: 5px;
    background: #fcf8f7;
    display: block;
        }

        .product-button {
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

        .product-button:hover {
            background: #75483f;
        }

        .product-message {
            color: #75483f;
            font-size: 14px;
            font-weight: 600;
        }

        @media screen and (max-width: 600px) {
            .product-card {
                padding: 22px 15px;
            }

            .product-form td {
                display: block;
                width: 100% !important;
                box-sizing: border-box;
            }

            .product-preview {
                max-width: 100%;
            }
        }

    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="product-page">

        <div class="product-card">

            <h2 class="product-heading">
                ADD <span>PRODUCT</span>
            </h2>

            <table class="product-form">

                <tr>
                    <td>
                        <asp:Label ID="Label1" runat="server" Text="Product Name"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text="Category"></asp:Label>
                    </td>
                    <td>
                        <asp:DropDownList ID="DropDownList1" runat="server">
                        </asp:DropDownList>
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Label ID="Label3" runat="server" Text="Description"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Label ID="Label4" runat="server" Text="Price"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Label ID="Label5" runat="server" Text="Stock"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Label ID="Label6" runat="server" Text="Product Image"></asp:Label>
                    </td>
                    <td>
                        <asp:FileUpload ID="FileUpload1" runat="server" />
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Label ID="Label7" runat="server" Text="Preview"></asp:Label>
                    </td>
                    <td>
                        <asp:Image ID="Image1" runat="server"
                            Height="300px"
                            Width="280px"
                            CssClass="product-preview" />
                    </td>
                </tr>

                <tr>
                    <td></td>
                    <td>
                        <asp:Button ID="Button1" runat="server"
                            OnClick="Button1_Click"
                            Text="Add Product"
                            CssClass="product-button" />
                    </td>
                </tr>

                <tr>
                    <td></td>
                    <td>
                        <asp:Label ID="Label8" runat="server"
                            Text="Label"
                            CssClass="product-message">
                        </asp:Label>
                    </td>
                </tr>

            </table>

        </div>

    </div>

</asp:Content>

