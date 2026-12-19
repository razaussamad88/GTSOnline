// *******************************************************************************
// Module       : member.aspx.cs
// Created By   : Raza us Samad (raza)
// Created On   : 10-Nov-2011
// Description  : This class is Member Page Code-Behind
//
// **************************** Modification History *****************************
// Who          Date			Description
// *******************************************************************************
// raza     Nov 17, 2011        DetailsView for member info
// raza     Nov 30, 2011        Update behavior in DetailsView for member info
// *******************************************************************************

using System;
using System.Configuration;
using System.Data;
using System.Web;
using System.Web.UI.WebControls;
using UI = System.Web.UI;

using GTSOnline.DataServiceRef;

namespace GTSOnline
{
    public partial class member : UI.Page
    {
        #region Constant
        private const string SuccessMessage = "Member account information updated. Operation Successfull!";
        private const string FailureMessage = "Member account information cannot be update. Operation Failed!";
        #endregion

        #region Member Variable
        private DataServiceClient _proxy;
        private LoginCredential _user;
        private Member _member;
        private DataTable _memberTable;
        #endregion

        #region Event Handler
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["login"] != null && !IsPostBack)
            {
                _user = (LoginCredential)Session["login"];
                _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);
                TextBox text = new TextBox();

                try
                {
                    if (_proxy.IsValidLogin(_user.LoginId, _user.Password))
                    {
                        dvMember.DataSource = _proxy.GetMemberView(_user.LoginId);
                        _proxy.EndSession();
                        dvMember.DataBind();

                        _memberTable = dvMember.DataSource as DataTable;
                        lblMemberName.InnerText = _memberTable.Rows[0].ItemArray[_memberTable.Columns["MemberFullName"].Ordinal].ToString();
                    }
                }
                catch (Exception exp)
                {
                    GenericMethod.ShowException(this, exp.Message, exp.StackTrace);
                }

                GenericMethod.ShowMessageByCookie(this, "member_update", SuccessMessage, FailureMessage);
            }
            else if (Session["login"] == null)
                Response.Redirect("login.aspx");
        }

        protected void OnLinkButtonUpdateItem_Click(object sender, EventArgs e)
        {
            PreserveDropDownValue();
            dvMember.UpdateItem(false);
            SaveMember();
        }

        protected void OnLinkButtonCancelItem_Click(object sender, EventArgs e)
        {
            _user = (LoginCredential)Session["login"];
            _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);

            VisibleButton(true, false, false);
            dvMember.ChangeMode(DetailsViewMode.ReadOnly);
            try
            {
                dvMember.DataSource = _proxy.GetMemberView(_user.LoginId);
                _proxy.EndSession();
                dvMember.DataBind();
            }
            catch (Exception exp)
            {
                GenericMethod.ShowException(this, exp.Message, exp.StackTrace);
            }
        }

        protected void OnLinkButtonEditItem_Click(object sender, EventArgs e)
        {
            _user = (LoginCredential)Session["login"];
            _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);

            VisibleButton(false, true, true);
            dvMember.ChangeMode(DetailsViewMode.Edit);

            try
            {
                dvMember.DataSource = _proxy.GetMemberTable(_user.LoginId);
                _proxy.EndSession();
            }
            catch (Exception exp)
            {
                GenericMethod.ShowException(this, exp.Message, exp.StackTrace);
            }

            dvMember.DataBind();
            BindSelectControls();
            // make DOB readonly from code-behind because ASP.NET cannot get values from ReadOnly textboxes
            // so set it readonly from code-behind
            ((TextBox)dvMember.FindControl("txtDateOfBirth")).Attributes.Add("ReadOnly", "true");
        }

        protected void OnDetailsViewMember_ItemUpdating(object sender, DetailsViewUpdateEventArgs e)
        {
            _member = new Member();
            _member.MemberFullName = e.NewValues["MemberFullName"].ToString();
            _member.Contact = e.NewValues["Contact"].ToString();
            _member.DateOfBirth = DateTime.Parse(e.NewValues["DateOfBirth"].ToString());
            _member.Email = e.NewValues["Email"].ToString();
            _member.Gender = ViewState["gender"].ToString();
            _member.MaritalStatus = ViewState["maritalStatus"].ToString();
            _member.LoginId = e.NewValues["LoginId"].ToString();
            _member.PkMemberId = int.Parse(e.NewValues["pkMemberId"].ToString());

            // store here, to save member object while page refreshing it self
            ViewState.Add("member", _member);
        }

        protected void OnDropDownGender_SelectedIndexChanged(object sender, EventArgs e)
        {
            PreserveDropDownValue();
        }

        protected void OnDropDownMaritalStatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            PreserveDropDownValue();
        }
        #endregion

        #region Method
        private void SaveMember()
        {
            _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);
            _member = (Member)ViewState["member"];

            try
            {
                if (_proxy.SaveMember(_member))
                {
                    Response.Cookies.Add(new HttpCookie("member_update", "true"));
                    Response.Redirect("Member.aspx");
                }
                else
                    Response.Cookies.Add(new HttpCookie("member_update", "false"));
            }
            catch (Exception exp)
            {
                GenericMethod.ShowException(this, exp.Message, exp.StackTrace);
            }
        }

        private void PreserveDropDownValue()
        {
            DropDownList ddlGender = dvMember.FindControl("ddlGender") as DropDownList;
            DropDownList ddlMaritalStatus = dvMember.FindControl("ddlMaritalStatus") as DropDownList;
            _memberTable = dvMember.DataSource as DataTable;

            ViewState.Add("maritalStatus", ddlMaritalStatus.SelectedValue);
            ViewState.Add("gender", ddlGender.SelectedValue);
        }

        private void BindSelectControls()
        {
            ListItem[] items;
            DropDownList txtGender = dvMember.FindControl("ddlGender") as DropDownList;
            DropDownList txtMaritalStatus = dvMember.FindControl("ddlMaritalStatus") as DropDownList;

            _memberTable = dvMember.DataSource as DataTable;
            _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);
            items = _proxy.GetEnumerationValues("Gender");

            foreach (ListItem item in items)
            {
                if (_memberTable.Rows[0].ItemArray[_memberTable.Columns["Gender"].Ordinal].ToString() == item.Value)
                    item.Selected = true;

                txtGender.Items.Add(item);
            }

            items = _proxy.GetEnumerationValues("Marital Status");

            foreach (ListItem item in items)
            {
                if (_memberTable.Rows[0].ItemArray[_memberTable.Columns["MaritalStatus"].Ordinal].ToString() == item.Value)
                    item.Selected = true;

                txtMaritalStatus.Items.Add(item);
            }
        }

        private void VisibleButton(bool Edit, bool Cancel, bool Update)
        {
            lbtnEditItem.Visible = Edit;
            lbtnUpdateItem.Visible = Update;
            lbtnCancelItem.Visible = Cancel;
        }
        #endregion
    }
}