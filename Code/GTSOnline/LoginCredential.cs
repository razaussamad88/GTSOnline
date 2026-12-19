// *******************************************************************************
// Module       : LoginCredential.cs
// Created By   : Raza us Samad (raza)
// Created On   : Nov 15, 2011
// Description  : This class is for storing Login Information
//
// **************************** Modification History *****************************
// Who          Date			Description
// *******************************************************************************
// 
// *******************************************************************************

using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace GTSOnline
{
    public class LoginCredential
    {
        #region Member Variable
        private string _loginId;
        private string _password;
        #endregion

        #region Properties
        public string Password
        {
            get { return _password; }
            set { _password = value; }
        }

        public string LoginId
        {
            get { return _loginId; }
            set { _loginId = value; }
        }

        public LoginCredential(string loginId, string password)
        {
            _loginId = loginId;
            _password = password;
        }
        #endregion
    }
}