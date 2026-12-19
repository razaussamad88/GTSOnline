// *******************************************************************************
// Module       : Login.cs
// Created By   : Raza us Samad (raza)
// Created On   : 20-Oct-2011
// Description  : Login Business Object
//
// **************************** Modification History *****************************
// Who          Date			Description
// *******************************************************************************
// 
// *******************************************************************************

using System.Runtime.Serialization;

namespace GTSOnline.BusinessObject
{
    [DataContract]
    public class Login
    {
        private string _loginID;
        private string _loginPassword;

        [DataMember]
        public string LoginID
        {
            get { return _loginID; }
            set { _loginID = value; }
        }

        [DataMember]
        public string LoginPassword
        {
            get { return _loginPassword; }
            set { _loginPassword = value; }
        }
    }
}