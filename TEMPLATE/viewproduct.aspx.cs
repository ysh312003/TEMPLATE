using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace TEMPLATE
{
    public partial class viewproduct : System.Web.UI.Page
    {
        DBConnectionclass db = new DBConnectionclass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                binddata();
            }
        }
        public void binddata()
        {
            string data = "select * from product_table";

            DataSet ds = db.Fn_Adapter(data);

            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            binddata();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);

            string del = "delete from product_table where product_id=" + getid;
            int delid = db.fn_nonquery(del);

            binddata();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            binddata();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);

            TextBox txtname = (TextBox)GridView1.Rows[i].Cells[2].Controls[0];
            TextBox txtdesc = (TextBox)GridView1.Rows[i].Cells[3].Controls[0];
            TextBox txtprice = (TextBox)GridView1.Rows[i].Cells[4].Controls[0];
            TextBox txtstock = (TextBox)GridView1.Rows[i].Cells[5].Controls[0];

            FileUpload fu = (FileUpload)GridView1.Rows[i].FindControl("FileUpload1");
            string photo = GridView1.DataKeys[i].Values["pro_image"].ToString();

            if (fu != null && fu.HasFile)
            {
                string filename = fu.FileName;
                fu.SaveAs(MapPath("~/Pic/" + filename));
                photo = "~/Pic/" + filename;
            }

            string up = "update product_table set pro_name='" + txtname.Text +
                        "',pro_desc='" + txtdesc.Text +
                        "',pro_price='" + txtprice.Text +
                        "',stock='" + txtstock.Text +
                        "',pro_image='" + photo +
                        "' where product_id=" + getid;

            int logid = db.fn_nonquery(up);

            GridView1.EditIndex = -1;
            binddata();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "addtocart")
            {
                int i = Convert.ToInt32(e.CommandArgument);
                int proid = Convert.ToInt32(GridView1.DataKeys[i].Values["product_id"]);
                int userid = Convert.ToInt32(Session["userid"]);

                string pricequery = "select pro_price from product_table where product_id=" + proid;
                string price = db.fn_scalar(pricequery);

                string ins = "insert into cart_table(pro_id,user_id,quantity,price,subtotal,cart_status) " +
                             "values(" + proid + "," + userid + ",1," + price + "," + price + ",1)";

                db.fn_nonquery(ins);

                Response.Redirect("cartdetails.aspx");
            }
        }
    }
}

