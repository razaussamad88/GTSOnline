// *******************************************************************************
// Module       : signout.aspx.cs
// Created By   : Raza us Samad (raza)
// Created On   : 10-Nov-2011
// Description  : This class is SignOut Page Code-Behind
//
// **************************** Modification History *****************************
// Who          Date			Description
// *******************************************************************************
// raza     Nov 28, 2011        Implement Try-Catch
// raza     Nov 29, 2011        Implement Booking Cancel
// *******************************************************************************

using System;
using System.Configuration;
using UI = System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

using GTSOnline.DataServiceRef;

namespace GTSOnline.Page
{
    public partial class bookingManager : UI.Page
    {
        #region Constant
        private const string SuccessMessage = "Congratulation! Your tickets booking has been confirmed. Your Booking Code is : ";
        private const string FailureMessage = "Booking Failure! Your booking confirmation has been failed.";
        #endregion

        #region Member Variable
        private DataServiceClient _proxy;
        private LoginCredential _user;
        protected string ShowAlert = @"return confirm('Do you want to Cancel it ?')";
        protected string markCross = "~/Image/Cross.png";
        protected string markTick = "~/Image/Tick.png";
        #endregion

        #region Event Handler
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["login"] != null && !IsPostBack)
            {
                try
                {
                    if (Request.Cookies["bookingCode"] != null && Request.Cookies["bookingCode"].Value != null)
                    {
                        String message = SuccessMessage + Request.Cookies["bookingCode"].Value;
                        Response.Cookies["bookingCode"].Expires = DateTime.Now.AddDays(-1);
                        GenericMethod.ShowMessageByCookie(this, "ticket_confirm", message, FailureMessage);
                    }

                    _user = (LoginCredential)Session["login"];
                    _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);

                    if (_proxy.IsValidLogin(_user.LoginId, _user.Password))
                    {
                        gvBooking.DataSource = _proxy.GetBooking(_user.LoginId);
                        _proxy.EndSession();
                        gvBooking.DataBind();
                        upBooking.Update();
                    }
                }
                catch (Exception exp)
                {
                    GenericMethod.ShowException(this, exp.Message, exp.StackTrace);
                }
            }
            else if (Session["login"] == null)
                Response.Redirect("login.aspx");
        }

        // when member select a booking item
        protected void OnGridViewBooking_SelectedIndexChanging(object sender, GridViewSelectEventArgs e)
        {
            _user = (LoginCredential)Session["login"];
            _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);

            string bookingCode = ((Label)gvBooking.Rows[e.NewSelectedIndex].Cells[2].Controls[1]).Text.Trim();
            Session["bookingCode"] = bookingCode;

            if (_proxy.IsValidLogin(_user.LoginId, _user.Password))
            {
                // select all ticket record to visible page number
                gvTicket.DataSource = _proxy.GetTicketList(bookingCode);
                gvBooking.DataSource = _proxy.GetBooking(_user.LoginId);
                _proxy.EndSession();

                // select selected index & show TicketList
                gvBooking.SelectedIndex = e.NewSelectedIndex;
                divTicketList.Visible = true;

                // update grids
                gvTicket.DataBind();
                gvBooking.DataBind();
                upTicketing.Update();
                upBooking.Update();
            }
        }

        // when member change the booking page
        protected void OnGridViewBooking_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            _user = (LoginCredential)Session["login"];
            _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);

            if (_proxy.IsValidLogin(_user.LoginId, _user.Password))
            {
                // select all booking record to visible page number
                gvBooking.DataSource = _proxy.GetBooking(_user.LoginId);
                _proxy.EndSession();

                // hide TicketList & unselect Selected Item
                divTicketList.Visible = false;
                gvBooking.SelectedIndex = -1;
                gvBooking.PageIndex = e.NewPageIndex;

                // update grids
                gvBooking.DataBind();
                upBooking.Update();
                upTicketing.Update();
            }
        }

        // when member change the ticketing page
        protected void OnGridViewTicket_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            _user = (LoginCredential)Session["login"];
            _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);

            if (_proxy.IsValidLogin(_user.LoginId, _user.Password))
            {
                gvTicket.DataSource = _proxy.GetTicketList(Session["bookingCode"].ToString());
                gvBooking.DataSource = _proxy.GetBooking(_user.LoginId);
                _proxy.EndSession();
                gvTicket.PageIndex = e.NewPageIndex;

                // update grids
                gvTicket.DataBind();
                gvBooking.DataBind();
                upTicketing.Update();
                upBooking.Update();
            }
        }

        protected void OnLinkButtonBookingCancel_Click(object sender, UI.ImageClickEventArgs e)
        {
            _user = (LoginCredential)Session["login"];
            _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);

            if (_proxy.IsValidLogin(_user.LoginId, _user.Password))
            {
                ImageButton cmdBtn = sender as ImageButton;
                GridViewRow row = cmdBtn.Parent.Parent as GridViewRow;
                _proxy.CancelBooking(cmdBtn.CommandArgument.ToString());
                gvBooking.DataSource = _proxy.GetBooking(_user.LoginId);
                _proxy.EndSession();
                divTicketList.Visible = false;

                // update grids
                gvTicket.DataBind();
                gvBooking.DataBind();
                upTicketing.Update();
                upBooking.Update();
            }
        }

        protected void OnLinkButtonTicketCancel_Click(object sender, UI.ImageClickEventArgs e)
        {
            _user = (LoginCredential)Session["login"];
            _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);

            if (_proxy.IsValidLogin(_user.LoginId, _user.Password))
            {
                ImageButton cmdBtn = sender as ImageButton;
                GridViewRow row = cmdBtn.Parent.Parent as GridViewRow;
                _proxy.CancelTicket(cmdBtn.CommandArgument.ToString());
                gvTicket.DataSource = _proxy.GetTicketList(Session["bookingCode"].ToString());
                gvBooking.DataSource = _proxy.GetBooking(_user.LoginId);
                _proxy.EndSession();

                // update grids
                gvTicket.DataBind();
                gvBooking.DataBind();
                upTicketing.Update();
                upBooking.Update();
            }
        }

        protected void OnGridViewBooking_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                BoundControls(e);
            }
        }

        protected void OnGridViewTicket_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                BoundControls(e);
            }
        }

        protected void OnGridViewTicket_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {

        }
        #endregion

        #region Method
        private void BoundControls(GridViewRowEventArgs e)
        {
            // loop all data rows
            foreach (DataControlFieldCell cell in e.Row.Cells)
            {
                // check all cells in one row
                foreach (UI.Control control in cell.Controls)
                {
                    ImageButton button = control as ImageButton;
                    if (button != null && button.CommandName == "Cancel")
                    {
                        bool isCancelled = bool.Parse(UI.DataBinder.Eval(e.Row.DataItem, "IsCancelled").ToString());
                        DateTime cancellationTime = DateTime.Parse(UI.DataBinder.Eval(e.Row.DataItem, "CancellationTime").ToString());

                        // cancellation time passed-away
                        if (cancellationTime < DateTime.Now || isCancelled)
                        {
                            button.Visible = false;
                        }
                    }
                }
            }
        }
        #endregion
    }
}