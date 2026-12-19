// *******************************************************************************
// Module       : membership.aspx.cs
// Created By   : Raza us Samad (raza)
// Created On   : 25-Oct-2011
// Description  : This class is Membership Page Code-Behind
//
// **************************** Modification History *****************************
// Who          Date			Description
// *******************************************************************************
// raza     Nov 28, 2011        Implement Try-Catch
// *******************************************************************************

using System;
using System.Configuration;
using System.Web.UI.WebControls;
using System.Reflection;
using UI = System.Web.UI;

using GTSOnline.DataServiceRef;
using log4net;

namespace GTSOnline
{
    public partial class membership : UI.Page
    {
        #region Member Variable
        private DataServiceClient _proxy;
        #endregion

        #region Event Handler
        protected void Page_Load(object sender, EventArgs e)
        {
            ListItem[] items;

            if (!IsPostBack)
                txtDateOfBirth.Attributes.Add("readonly", "readonly");

            try
            {
                _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);
                items = _proxy.GetEnumerationValues("Gender");

                foreach (ListItem item in items)
                    txtGender.Items.Add(item);

                items = _proxy.GetEnumerationValues("Marital Status");

                foreach (ListItem item in items)
                    txtMaritalStatus.Items.Add(item);
            }
            catch (Exception exp)
            {
                GenericMethod.ShowException(this, exp.Message, exp.StackTrace);
            }
        }

        protected void OnButtonSubmit_Click(object sender, EventArgs e)
        {
            _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);

            Member member = new Member();
            member.PkMemberId = -1;
            member.LoginId = txtLoginId.Value;
            member.Password = txtPassword.Value;
            member.MemberFullName = txtFullName.Value;
            member.Email = txtEmail.Value;
            member.Gender = txtGender.Value;
            member.MaritalStatus = txtMaritalStatus.Value;
            member.DateOfBirth = DateTime.Parse(txtDateOfBirth.Text);
            member.Contact = txtContact.Value;

            if (_proxy.SaveMember(member))
            {
                Session["login"] = new LoginCredential(txtLoginId.Value, txtPassword.Value);
                _proxy.EndSession();
                Response.Redirect("member.aspx", true);
            }
        }
        #endregion
    }
}