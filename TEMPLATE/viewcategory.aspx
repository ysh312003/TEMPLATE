<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="viewcategory.aspx.cs" Inherits="TEMPLATE.viewcategory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td>
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="cate_id,cate_image" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowDeleting="GridView1_RowDeleting1" OnRowEditing="GridView1_RowEditing" OnRowUpdating="GridView1_RowUpdating" OnSelectedIndexChanged="GridView1_SelectedIndexChanged1">
                    <Columns>
                        <asp:CommandField HeaderText="Update" ShowEditButton="True" />
                        <asp:CommandField HeaderText="Delete" ShowDeleteButton="True" />
                        <asp:BoundField DataField="cate_name" HeaderText="Category Name" />
                        <asp:BoundField DataField="cate_desc" HeaderText="Description" />
                        <asp:TemplateField HeaderText="Photo">
                            <ItemTemplate>
                                <asp:Image ID="Image2" runat="server" Height="101px" ImageUrl='<%# Eval("cate_image") %>' Width="126px" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataTemplate>
                        <asp:Image ID="Image1" runat="server" Height="83px" ImageUrl='<%# Eval("cate_image") %>' Width="150px" />
                    </EmptyDataTemplate>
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



<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="viewcategory.aspx.cs" Inherits="TEMPLATE.viewcategory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        .category-page {
            background: #f8f5f3;
            padding: 55px 25px;
            min-height: 500px;
            font-family: 'Montserrat', sans-serif;
        }

        .category-card {
            max-width: 1150px;
            margin: 0 auto;
            background: #ffffff;
            padding: 35px;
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

        .category-grid {
            width: 100%;
            border-collapse: collapse;
            border: 1px solid #d8b8b2;
            color: #514541;
            font-size: 14px;
            text-align: center;
        }

        .category-grid th {
            background: #9f655c;
            color: #ffffff;
            padding: 16px 12px;
            border: 1px solid #d8b8b2;
            font-weight: 600;
            letter-spacing: 0.5px;
        }

        .category-grid td {
            padding: 14px 12px;
            border: 1px solid #d8b8b2;
            background: #ffffff;
            vertical-align: middle;
        }

        .category-grid tr:nth-child(even) td {
            background: #fcf8f7;
        }

        .category-grid tr:hover td {
            background: #f7eeeb;
        }

        .category-grid img {
            width: 200px;
            height: 300px;
            object-fit: cover;
            border-radius: 10px;
            border: 1px solid #eadbd7;
            padding: 3px;
            background: #ffffff;
        }

        .category-grid a {
            color: #9f655c;
            font-weight: 600;
            text-decoration: none;
            margin: 0 5px;
        }

        .category-grid a:hover {
            color: #75483f;
            text-decoration: underline;
        }

        @media screen and (max-width: 768px) {
            .category-card {
                padding: 15px;
                overflow-x: auto;
            }

            .category-grid {
                min-width: 650px;
            }
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="category-page">

        <div class="category-card">

            <h2 class="category-heading">
                CATEGORY <span>COLLECTION</span>
            </h2>

            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="cate_id,cate_image"
                OnRowCancelingEdit="GridView1_RowCancelingEdit"
                OnRowDeleting="GridView1_RowDeleting1"
                OnRowEditing="GridView1_RowEditing"
                OnRowUpdating="GridView1_RowUpdating"
                OnSelectedIndexChanged="GridView1_SelectedIndexChanged1"
                CssClass="category-grid"
                GridLines="Both">

                <Columns>

                    <asp:CommandField HeaderText="Update" ShowEditButton="True" />

                    <asp:CommandField HeaderText="Delete" ShowDeleteButton="True" />

                    <asp:BoundField DataField="cate_name" HeaderText="Category Name" />

                    <asp:BoundField DataField="cate_desc" HeaderText="Description" />

                    <asp:TemplateField HeaderText="Photo">
    <ItemTemplate>
        <asp:Image ID="Image2" runat="server"
            Height="300px"
            ImageUrl='<%# Eval("cate_image") %>'
            Width="230px" />
    </ItemTemplate>

    <EditItemTemplate>
        <asp:Image ID="Image3" runat="server"
            ImageUrl='<%# Eval("cate_image") %>'
            Width="100px" Height="120px" />
        <br />
        <asp:FileUpload ID="FileUpload1" runat="server" />
    </EditItemTemplate>
</asp:TemplateField>

                </Columns>

                <EmptyDataTemplate>
                    <div style="padding: 25px; color: #968782;">
                        No categories available.
                    </div>
                </EmptyDataTemplate>

            </asp:GridView>

        </div>

    </div>

</asp:Content>

