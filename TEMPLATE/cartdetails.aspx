<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="cartdetails.aspx.cs" Inherits="TEMPLATE.cartdetails" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 606px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td class="auto-style1">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="cart_id" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowDeleting="GridView1_RowDeleting" OnRowEditing="GridView1_RowEditing" OnRowUpdating="GridView1_RowUpdating">
                    <Columns>
                        <asp:BoundField DataField="pro_name" HeaderText="Product Name" />
                        <asp:BoundField DataField="quantity" HeaderText="Quantity" />
                        <asp:BoundField DataField="price" HeaderText="Price" />
                        <asp:BoundField DataField="subtotal" HeaderText="Subtotal" />
                        <asp:CommandField HeaderText="Update" ShowEditButton="True" />
                        <asp:CommandField HeaderText="Delete" ShowDeleteButton="True" />
                        <asp:TemplateField HeaderText="Product Image">
                            <ItemTemplate>
                                <asp:Image ID="Image2" runat="server" Height="76px" ImageUrl='<%# Eval("pro_image") %>' Width="154px" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataTemplate>
                        <asp:Image ID="Image1" runat="server" Height="53px" ImageUrl='<%# Eval("pro_image") %>' Width="112px" />
                    </EmptyDataTemplate>
                </asp:GridView>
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
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">
                <asp:Label ID="Label1" runat="server" Text="Grand Total:"></asp:Label>
            </td>
            <td>
                &nbsp;</td>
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
            <td>
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Confirm Order" />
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



<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="cartdetails.aspx.cs" Inherits="TEMPLATE.cartdetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        .cart-page {
            max-width: 1100px;
            margin: 50px auto;
            padding: 30px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
        }

        .cart-heading {
            text-align: center;
            color: #704786;
            font-size: 30px;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .cart-description {
            text-align: center;
            color: #888;
            margin-bottom: 30px;
        }

        .cart-table {
            width: 100%;
            border-collapse: collapse;
            text-align: center;
        }

        .cart-table th {
            background-color: #704786;
            color: white;
            padding: 15px 10px;
            font-size: 15px;
        }

        .cart-table td {
            padding: 14px 10px;
            border-bottom: 1px solid #eee;
            color: #444;
        }

        .cart-table tr:nth-child(even) {
            background-color: #faf7fc;
        }

         .cart-table img {
            border-radius: 10px;
            object-fit: contain;
            width: 120px !important;
            height: 140px !important;
            padding: 5px;
         }

        .cart-table a {
            color: #704786;
            font-weight: bold;
            text-decoration: none;
        }

        .cart-table a:hover {
            color: #a16bb8;
            text-decoration: underline;
        }

        .total-area {
            text-align: right;
            margin-top: 30px;
            padding: 20px;
            background: #f8f2fb;
            border-radius: 10px;
        }

        .total-label {
            color: #704786;
            font-size: 23px;
            font-weight: bold;
        }

        .order-button {
            background-color: #704786;
            color: white;
            border: none;
            padding: 13px 30px;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 18px;
        }

        .order-button:hover {
            background-color: #543465;
        }

        @media screen and (max-width: 768px) {
            .cart-page {
                margin: 20px 10px;
                padding: 15px;
                overflow-x: auto;
            }

            .cart-table {
                min-width: 650px;
            }
        }

    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="cart-page">

        <h2 class="cart-heading">My Shopping Cart</h2>

        <p class="cart-description">
            Review your selected products before confirming your order.
        </p>

        <asp:GridView ID="GridView1" runat="server"
            AutoGenerateColumns="False"
            DataKeyNames="cart_id"
            CssClass="cart-table"
            OnRowCancelingEdit="GridView1_RowCancelingEdit"
            OnRowDeleting="GridView1_RowDeleting"
            OnRowEditing="GridView1_RowEditing"
            OnRowUpdating="GridView1_RowUpdating">

            <Columns>

                <asp:BoundField DataField="pro_name" HeaderText="Product Name" />

                <asp:BoundField DataField="quantity" HeaderText="Quantity" />

                <asp:BoundField DataField="price" HeaderText="Price" />

                <asp:BoundField DataField="subtotal" HeaderText="Subtotal" />

                <asp:CommandField HeaderText="Update" ShowEditButton="True" />

                <asp:CommandField HeaderText="Delete" ShowDeleteButton="True" />

                <asp:TemplateField HeaderText="Product Image">
                    <ItemTemplate>
                        <asp:Image ID="Image2" runat="server" Height="140px" ImageUrl='<%# Eval("pro_image") %>' Width="120px" />
                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>

            <EmptyDataTemplate>
                Your shopping cart is empty.
            </EmptyDataTemplate>

        </asp:GridView>

        <div class="total-area">

            <asp:Label ID="Label1" runat="server"
                Text="Grand Total:"
                CssClass="total-label">
            </asp:Label>

            <br />

            <asp:Button ID="Button1" runat="server"
                OnClick="Button1_Click"
                Text="Confirm Order"
                CssClass="order-button" />

        </div>

    </div>

</asp:Content>

