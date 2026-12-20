<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="viewproduct.aspx.cs" Inherits="TEMPLATE.viewproduct" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td>
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="product_id,pro_image" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowDeleting="GridView1_RowDeleting" OnRowEditing="GridView1_RowEditing" OnRowUpdating="GridView1_RowUpdating" OnRowCommand="GridView1_RowCommand">
                    <Columns>
                        <asp:CommandField HeaderText="Update" ShowEditButton="True" />
                        <asp:CommandField HeaderText="Delete" ShowDeleteButton="True" />
                        <asp:BoundField DataField="pro_name" HeaderText="Product Name" />
                        <asp:BoundField DataField="pro_desc" HeaderText="Description" />
                        <asp:BoundField DataField="pro_price" HeaderText="Price" />
                        <asp:BoundField DataField="stock" HeaderText="Stock" />
                        <asp:TemplateField HeaderText="Photo">
                            <ItemTemplate>
                                <asp:Image ID="Image1" runat="server" Height="165px" Width="140px" ImageUrl='<%# Eval("pro_image") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Cart">
    <ItemTemplate>
        <asp:Button ID="ButtonCart" runat="server" Text="Add to Cart"
            CommandName="addtocart"
            CommandArgument='<%# Container.DataItemIndex %>' />
    </ItemTemplate>
</asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </td>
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


<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="viewproduct.aspx.cs" Inherits="TEMPLATE.viewproduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        .product-grid {
          border-collapse: collapse;
          border: 1px solid #d8b8b2;
          width: 100%;
        }

        .product-grid th,
        .product-grid td {
            border: 1px solid #d8b8b2;
            padding: 12px;
         }
        .product-page {
            background: #f8f5f3;
            padding: 65px 25px;
            min-height: 650px;
            font-family: 'Montserrat', sans-serif;
        }

        .product-card {
            max-width: 1250px;
            margin: 0 auto;
            background: #ffffff;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 12px 40px rgba(65, 45, 45, 0.08);
            border-top: 4px solid #b77b70;
        }

        .product-heading {
            text-align: center;
            margin-bottom: 35px;
        }

        .product-heading h2 {
            color: #352d2b;
            font-size: 32px;
            font-weight: 600;
            letter-spacing: 1px;
            margin-bottom: 10px;
        }

        .product-heading p {
            color: #968782;
            font-size: 12px;
            letter-spacing: 1.5px;
        }

        .product-grid {
            width: 100%;
            border-collapse: collapse;
            border: 1px solid #eee5e1;
            color: #514441;
            font-size: 13px;
        }

        .product-grid th {
            background: #9f655c;
            color: #ffffff;
            padding: 16px 10px;
            text-align: center;
            font-size: 12px;
            font-weight: 600;
            letter-spacing: 0.4px;
            border: none;
        }

        .product-grid td {
            padding: 14px 10px;
            text-align: center;
            vertical-align: middle;
            border-bottom: 1px solid #eee5e1;
            background: #ffffff;
        }

        .product-grid tr:nth-child(even) td {
            background: #fdf9f8;
        }

        .product-grid input[type="text"] {
            max-width: 130px;
            padding: 7px;
            border: 1px solid #e5dcd8;
            border-radius: 3px;
            color: #514441;
        }

        .product-grid a {
            color: #9f655c;
            font-weight: 600;
            text-decoration: none;
        }

        .product-grid a:hover {
            color: #75483f;
        }

        .product-grid img {
            object-fit: cover;
            border-radius: 5px;
            border: 1px solid #eee5e1;
            padding: 3px;
            background: #ffffff;
        }

        .product-grid input[type="submit"],
        .product-grid input[type="button"] {
            background: #9f655c;
            color: #ffffff;
            border: none;
            border-radius: 4px;
            padding: 10px 14px;
            font-family: 'Montserrat', sans-serif;
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 0.5px;
            cursor: pointer;
            transition: 0.3s;
        }

        .product-grid input[type="submit"]:hover,
        .product-grid input[type="button"]:hover {
            background: #75483f;
        }

        @media (max-width: 768px) {
            .product-card {
                padding: 20px 12px;
                overflow-x: auto;
            }

            .product-grid {
                min-width: 850px;
            }

            .product-heading h2 {
                font-size: 26px;
            }
        }

    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="product-page">

        <div class="product-card">

            <div class="product-heading">
                <h2>Our Products</h2>
                <p>EXPLORE OUR EXCLUSIVE COLLECTION</p>
            </div>

            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="product_id,pro_image"
                OnRowCancelingEdit="GridView1_RowCancelingEdit"
                OnRowDeleting="GridView1_RowDeleting"
                OnRowEditing="GridView1_RowEditing"
                OnRowUpdating="GridView1_RowUpdating"
                OnRowCommand="GridView1_RowCommand"
                CssClass="product-grid"
                GridLines="None"
                Width="100%">

                <Columns>

                    <asp:CommandField HeaderText="Update"
                        ShowEditButton="True" />

                    <asp:CommandField HeaderText="Delete"
                        ShowDeleteButton="True" />

                    <asp:BoundField DataField="pro_name"
                        HeaderText="Product Name" />

                    <asp:BoundField DataField="pro_desc"
                        HeaderText="Description" />

                    <asp:BoundField DataField="pro_price"
                        HeaderText="Price" />

                    <asp:BoundField DataField="stock"
                        HeaderText="Stock" />

                   <asp:TemplateField HeaderText="Photo">
    <ItemTemplate>
        <asp:Image ID="Image1" runat="server"
            Height="300px"
            Width="190px"
            ImageUrl='<%# Eval("pro_image") %>' />
    </ItemTemplate>

    <EditItemTemplate>
        <asp:Image ID="Image2" runat="server"
            ImageUrl='<%# Eval("pro_image") %>'
            Height="120px" Width="100px" />
        <br />
        <asp:FileUpload ID="FileUpload1" runat="server" />
    </EditItemTemplate>
</asp:TemplateField>


                    <asp:TemplateField HeaderText="Cart">
                        <ItemTemplate>
                            <asp:Button ID="ButtonCart" runat="server"
                                Text="Add to Cart"
                                CommandName="addtocart"
                                CommandArgument='<%# Container.DataItemIndex %>' />
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>

    </div>

</asp:Content>

