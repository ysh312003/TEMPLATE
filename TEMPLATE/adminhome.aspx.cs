using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TEMPLATE
{
    public partial class adminhome : System.Web.UI.Page
    {
        DBConnectionclass db = new DBConnectionclass();
        protected void Page_Load(object sender, EventArgs e)
        {
            string log = "select username from login1 where reg_id=" + Session["userid"] + "";
            string logid = db.fn_scalar(log);
            Label1.Text = "WELCOME " + logid;
        }

        
    }
}