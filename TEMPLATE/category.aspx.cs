using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TEMPLATE
{
    public partial class category : System.Web.UI.Page
    {
        DBConnectionclass db = new DBConnectionclass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Label4.Visible = false;
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string ph = "~/Pic/" + FileUpload1.FileName;
            FileUpload1.SaveAs(MapPath(ph));
            string ins = "insert into category_table values('" + TextBox1.Text + "','" + TextBox2.Text + "','" + ph + "')";
            int i = db.fn_nonquery(ins);
            if (i == 1)
            {
                Label4.Visible = true;
                Label4.Text = "Category Added Successfully!";
            }
            else
            {
                Label4.Visible = true;
                Label4.Text = "Category could not be added!";
            }
        }
    }
}