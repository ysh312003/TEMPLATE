using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TEMPLATE
{
    public partial class login : System.Web.UI.Page
    {
        DBConnectionclass db = new DBConnectionclass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Label3.Visible = false;
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string log = "select count(reg_id) from login1 where username='" + TextBox1.Text + "' and password='" + TextBox2.Text + "'";
            string logid = db.fn_scalar(log);
            int cid = Convert.ToInt32(logid);
            if (cid == 1)
            {
                string str1 = "select reg_id from login1 where username='" + TextBox1.Text + "' and password='" + TextBox2.Text + "'";
                string regid = db.fn_scalar(str1);
                Session["userid"] = regid;

                Response.Write("Logged in Reg ID: " + Session["userid"]);

                string str2 = "select log_type from login1 where username='" + TextBox1.Text + "' and password='" + TextBox2.Text + "'";
                string logtype = db.fn_scalar(str2);
                Session["logtype"] = logtype;
                if (logtype == "admin")
                {
                    Label3.Text = "Login successful";
                    Response.Redirect("adminhome.aspx");
                }
                else if (logtype == "user")
                {
                    Label3.Text = "Login successful";
                    Response.Redirect("userhome.aspx");
                }
            }
            else
            {
                Label3.Text = "Invalid username or password";
            }
        }
    }
}