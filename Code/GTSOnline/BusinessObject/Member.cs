// *******************************************************************************
// Module       : Member.cs
// Created By   : Raza us Samad (raza)
// Created On   : Nov 10, 2011
// Description  : Member Business Object
//
// **************************** Modification History *****************************
// Who          Date			Description
// *******************************************************************************
//
// *******************************************************************************

using System;
using System.Runtime.Serialization;

namespace GTSOnline.BusinessObject
{
    [DataContract]
    public class Member
    {
        private string _loginId;
        private string _password;
        private string _memberFullName;
        private DateTime _dateOfBirth;
        private string _contact;
        private string _gender;
        private string _maritalStatus;
        private DateTime _createdDate;
        private DateTime _lastLogin;
        private string _email;
        private int _pkMemberId;

        [DataMember]
        public int PkMemberId
        {
            get { return _pkMemberId; }
            set { _pkMemberId = value; }
        }

        [DataMember]
        public string Email
        {
            get { return _email; }
            set { _email = value; }
        }

        [DataMember]
        public DateTime CreatedDate
        {
            get { return _createdDate; }
            set { _createdDate = value; }
        }

        [DataMember]
        public DateTime LastLogin
        {
            get { return _lastLogin; }
            set { _lastLogin = value; }
        }

        [DataMember]
        public string Contact
        {
            get { return _contact; }
            set { _contact = value; }
        }

        [DataMember]
        public string Gender
        {
            get { return _gender; }
            set { _gender = value; }
        }

        [DataMember]
        public string MaritalStatus
        {
            get { return _maritalStatus; }
            set { _maritalStatus = value; }
        }

        [DataMember]
        public string LoginId
        {
            get { return _loginId; }
            set { _loginId = value; }
        }

        [DataMember]
        public string Password
        {
            get { return _password; }
            set { _password = value; }
        }

        [DataMember]
        public string MemberFullName
        {
            get { return _memberFullName; }
            set { _memberFullName = value; }
        }

        [DataMember]
        public DateTime DateOfBirth
        {
            get { return _dateOfBirth; }
            set { _dateOfBirth = value; }
        }
    }
}