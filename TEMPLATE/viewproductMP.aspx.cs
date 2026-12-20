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
    public partial class viewproductMP : System.Web.UI.Page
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
            if (Session["cateid"] == null)
            {
                Response.Redirect("userhome.aspx");
                return;
            }

            int cateid = Convert.ToInt32(Session["cateid"]);

            string data = "select * from product_table where cate_id=" + cateid;

            DataSet ds = db.Fn_Adapter(data);

            DataList1.DataSource = ds;
            DataList1.DataBind();
        }

        protected void DataList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "addtocart")
            {
                if (Session["userid"] == null)
                {
                    Response.Redirect("login.aspx");
                    return;
                }

                int proid = Convert.ToInt32(e.CommandArgument);

                int userid = Convert.ToInt32(Session["userid"]);

                string pricequery =
                    "select pro_price from product_table where product_id=" + proid;

                string price = db.fn_scalar(pricequery);

                string ins =
                    "insert into cart_table(pro_id,user_id,quantity,price,subtotal,cart_status) " +
                    "values(" + proid + "," + userid + ",1," + price + "," + price + ",1)";

                db.fn_nonquery(ins);

                Response.Redirect("cartdetails.aspx");
            }
        }
    }
}