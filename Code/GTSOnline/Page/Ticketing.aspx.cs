// *******************************************************************************
// Module       : ticketing.aspx.cs
// Created By   : Raza us Samad (raza)
// Created On   : Nov 10, 2011
// Description  : This class is Ticketing Page Code-Behind
//
// **************************** Modification History *****************************
// Who          Date			Description
// *******************************************************************************
// raza     Nov 25, 2011        Implement Try-Catch
// *******************************************************************************

using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Web;
using System.Xml.Linq;
using UI = System.Web.UI;

using GTSOnline.DataServiceRef;

namespace GTSOnline
{
    public partial class ticketing : UI.Page
    {
        #region Constant
        protected const string ShowAlert = @"return confirm('Do you want to Cancel it ?')";
        private const string Currency = " PKR";
        private const string ErrorOccured = "Operation Unsuccessful";        
        #endregion

        #region Member Variable
        private DataServiceClient _proxy;
        private LoginCredential _user;
        private Member _member;
        private string _xmlBooking;
        private int[] _bookingTotal;
        #endregion

        #region Event Handler
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["login"] != null && !IsPostBack && Session["booking"] != null)
            {
                _xmlBooking = Session["booking"].ToString();
                int[] total = { int.Parse(Session["adult"].ToString()),
                                int.Parse(Session["child"].ToString()),
                                int.Parse(Session["infant"].ToString()) };

                _bookingTotal = total;
                SetPageValues();

                _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);
                _user = (LoginCredential)Session["login"];

                try
                {
                    if (_proxy.IsValidLogin(_user.LoginId, _user.Password))
                    {
                        DataTable table;
                        int index = 0;
                        string[] title = { "Adult", "Child", "Infant" };
                        string[] ticketType = { "A", "C", "I" };

                        _member = _proxy.GetMemberData(_user.LoginId);
                        _proxy.EndSession();

                        while (index < 3)
                        {
                            if (total[index] > 0)
                            {
                                table = new System.Data.DataTable();
                                table.Columns.Add("FlightNumber");
                                table.Columns.Add("TicketNumber");
                                table.Columns.Add("PassengerName");
                                table.Columns.Add("TicketType");
                                table.Columns.Add("Contact");
                                table.Columns.Add("Email");

                                for (int i = 1; i <= total[index]; i++)
                                {
                                    table.Rows.Add("PK706", GenericMethod.GetGeneratedNumber(), "Passenger Name", ticketType[index], _member.Contact, _member.Email);
                                }

                                switch (title[index])
                                {
                                    case "Adult":
                                        divAdultTicket.Visible = true;
                                        gvAdult.DataSource = table;
                                        gvAdult.DataBind();
                                        break;
                                    case "Child":
                                        divChildTicket.Visible = true;
                                        gvChild.DataSource = table;
                                        gvChild.DataBind();
                                        break;
                                    case "Infant":
                                        divInfantTicket.Visible = true;
                                        gvInfant.DataSource = table;
                                        gvInfant.DataBind();
                                        break;
                                }
                            }

                            index++;
                        }
                    }
                }
                catch (Exception exp)
                {
                    GenericMethod.ShowException(this, exp.Message, exp.StackTrace);
                }
            }
            else if (Session["login"] == null)
            {
                Response.Redirect("login.aspx", true);
            }
        }

        protected void OnButtonConfirm_Click(object sender, EventArgs e)
        {
            if (Request.Form != null)
            {
                List<string> list = new List<string>() { 
                    "txtFlightNumber", "txtTicketNumber", "txtPassengerName", "txtContact", "txtEmail", "txtTicketType"
                };

                string xmlTicketing = GenerateXML(list);
                _xmlBooking = Session["booking"].ToString();
                _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);
                _user = (LoginCredential)Session["login"];

                if (_proxy.IsValidLogin(_user.LoginId, _user.Password))
                {
                    _proxy.MakeTicket(_xmlBooking, xmlTicketing);
                    _proxy.EndSession();

                    Response.Cookies.Add(new HttpCookie("bookingCode", lblBookingCode.Text));
                    Response.Cookies.Add(new HttpCookie("ticket_confirm", "true"));
                    Response.Redirect("BookingManager.aspx");
                }

                GenericMethod.ShowMessageBox(this, ErrorOccured);
            }
        }
        #endregion

        #region Method
        private string GenerateXML(List<string> formFields)
        {
            string keyName;
            int attributeCount = 5;
            string date = string.Empty;
            XElement tickets = new XElement("tickets");
            XElement ticket = new XElement("ticket");

            foreach (string key in Request.Form.AllKeys)
            {
                keyName = key.Substring(key.LastIndexOf('$') + 1);

                // if field required
                if (formFields.Contains(keyName))
                {
                    switch (attributeCount)
                    {
                        // create to single ticket Element with single attribute
                        case 5:
                            ticket = new XElement("ticket");
                            ticket.SetAttributeValue(keyName.Replace("txt", ""), Request.Form[key].ToString());
                            attributeCount--;
                            break;
                        // add a ticket to tickets Element
                        case 0:
                            ticket.SetAttributeValue(keyName.Replace("txt", ""), Request.Form[key].ToString());
                            tickets.Add(ticket);
                            attributeCount = 5;
                            break;
                        // create more attributes of single ticket Element
                        default:
                            ticket.SetAttributeValue(keyName.Replace("txt", ""), Request.Form[key].ToString());
                            attributeCount--;
                            break;
                    }
                }
            }

            return tickets.ToString(SaveOptions.DisableFormatting);
        }

        private void SetPageValues()
        {
            Fare fare = (Fare)Session["fare"];
            int toLocationId;
            int fromLocationId;

            // get values from booking XML to show on ticket page
            toLocationId = int.Parse(XElement.Parse(_xmlBooking).Attribute("DestinationLocation").Value);
            fromLocationId = int.Parse(XElement.Parse(_xmlBooking).Attribute("SourceLocation").Value);
            lblBookingCode.Text = XElement.Parse(_xmlBooking).Attribute("BookingCode").Value;
            lblTotal.Text = Decimal.Parse(XElement.Parse(_xmlBooking).Attribute("Amount").Value).ToString("N2") + Currency;

            if (_bookingTotal[0] > 0)
                lblPerAdult.Text = fare.AdultFare.ToString("N2") + Currency + " x " + _bookingTotal[0];
            else
                lblPerAdult.Text = "----";

            if (_bookingTotal[1] > 0)
                lblPerChild.Text = fare.ChildFare.ToString("N2") + Currency + " x " + _bookingTotal[1];
            else
                lblPerChild.Text = "----";

            if (_bookingTotal[2] > 0)
                lblPerInfant.Text = fare.InfantFare.ToString("N2") + Currency + " x " + _bookingTotal[2];
            else
                lblPerInfant.Text = "----";

            lblTax.Text = "+ " + fare.TaxesAndFees.ToString("N2") + Currency + " x " + (_bookingTotal[0] + _bookingTotal[1] + _bookingTotal[2]);

            try
            {
                _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);
                lblLocations.Text = "From " +
                    _proxy.GetEnumerationValueById(fromLocationId) + " to " + _proxy.GetEnumerationValueById(toLocationId);
                _proxy.EndSession();
            }
            catch (Exception exp)
            {
                GenericMethod.ShowException(this, exp.Message, exp.StackTrace);
            }
        }
        #endregion
    }
}