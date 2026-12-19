// *******************************************************************************
// Module       : login.aspx.cs
// Created By   : Raza us Samad (raza)
// Created On   : 10-Nov-2011
// Description  : This class is Login Page Code-Behind
//
// **************************** Modification History *****************************
// Who          Date			Description
// *******************************************************************************
// raza     Nov 28, 2011        Implement Try-Catch
// *******************************************************************************

using System;
using System.Configuration;
using System.Web;
using UI = System.Web.UI;

using GTSOnline.DataServiceRef;

namespace GTSOnline
{
    public partial class login : UI.Page
    {
        #region Member Variable
        private DataServiceClient _proxy;
        #endregion

        #region EventHandler
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["login"] != null)
                Response.Redirect("member.aspx");
        }

        protected void OnButtonLogin_Click(object sender, EventArgs e)
        {
            _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);

            if (_proxy.IsValidLogin(txtLoginId.Value, txtPassword.Value))
            {
                _proxy.SetLastLogin(txtLoginId.Value);
                Session["login"] = new LoginCredential(txtLoginId.Value.ToString(), txtPassword.Value.ToString());
                _proxy.EndSession();
                Response.Redirect("member.aspx", true);
            }
            else
                lblMessage.InnerText = Message.InvalidCredential;
        }
        #endregion
    }
}