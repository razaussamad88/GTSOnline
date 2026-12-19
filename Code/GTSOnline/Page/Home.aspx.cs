// *******************************************************************************
// Module       : home.aspx.cs
// Created By   : Raza us Samad (raza)
// Created On   : 10-Nov-2011
// Description  : This class is Home Page Code-Behind
//
// **************************** Modification History *****************************
// Who          Date			Description
// *******************************************************************************
// 
// *******************************************************************************

using System;
using UI = System.Web.UI;

namespace GTSOnline
{
    public partial class home : UI.Page
    {
        #region Constant
        private const string SuccessMessage = "You are successfully sign out!";
        private const string FailureMessage = "Error occured, while signing out!";
        #endregion

        #region Event Handler
        protected void Page_Load(object sender, EventArgs e)
        {
            GenericMethod.ShowMessageByCookie(this, "signout", SuccessMessage, FailureMessage);
        }
        #endregion
    }
}