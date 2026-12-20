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
    public partial class userhomepage : System.Web.UI.Page
    {
        DBConnectionclass conn = new DBConnectionclass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                binddata();
            }
        }
        public void binddata()
        {
            string s = "SELECT cate_id, cate_name, cate_image " +
                       "FROM category_table";

            DataSet ds = conn.Fn_Adapter(s);

            //DataList1.DataSource = ds;
            //DataList1.DataBind();
        }

        protected void ImageButton1_Command(
            object sender, CommandEventArgs e)
        {
            if (e.CommandArgument != null)
            {
                int cateid = Convert.ToInt32(e.CommandArgument);

                Session["cateid"] = cateid;

                Response.Redirect("viewproductMP.aspx");
            }
        }
    }
}
