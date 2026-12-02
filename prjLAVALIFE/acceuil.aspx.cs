using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjLAVALIFE
{
    public partial class acceuil : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack == false)
            {
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            //  vers la page de connexion
            Response.Redirect("login.aspx");
        }

        protected void btnSignUp_Click(object sender, EventArgs e)
        {
            // vers la page de connexion ou d'inscription
            Response.Redirect("login.aspx");
        }

        protected void btnStartNow_Click(object sender, EventArgs e)
        {
            // vers la page de connexion
            Response.Redirect("login.aspx");
        }
    }
}