// *******************************************************************************
// Module       : signout.aspx.cs
// Created By   : Raza us Samad (raza)
// Created On   : 10-Nov-2011
// Description  : This class is SignOut Page Code-Behind
//
// **************************** Modification History *****************************
// Who          Date			Description
// *******************************************************************************
// 
// *******************************************************************************

using System;
using System.Web;
using UI = System.Web.UI;

namespace GTSOnline
{
    public partial class signout : UI.Page
    {
        #region Event Handler
        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Cookies.Clear();
            Session.Clear();
            Response.Cookies.Add(new HttpCookie("signout", "true"));            
            Response.Redirect("home.aspx");
        }
        #endregion
    }
}