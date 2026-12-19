// *******************************************************************************
// Module       : booking.aspx.cs
// Created By   : Raza us Samad (raza)
// Created On   : Nov 15, 2011
// Description  : This class is Booking Page Code-Behind
//
// **************************** Modification History *****************************
// Who          Date			Description
// *******************************************************************************
// raza     Nov 28, 2011        Implement Try-Catch
// *******************************************************************************

using System;
using System.Configuration;
using System.Web.UI.WebControls;
using System.Xml.Linq;
using UI = System.Web.UI;

using GTSOnline.DataServiceRef;

namespace GTSOnline
{
    public partial class booking : UI.Page
    {
        #region Member Variable
        private DataServiceClient _proxy;
        private LoginCredential _user;
        #endregion

        #region Event Handler
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["login"] != null && !IsPostBack)
            {
                ListItem[] items = null;

                DT_txtDepartureDate.Attributes.Add("readonly", "readonly");
                DT_txtReturnDate.Attributes.Add("readonly", "readonly");
                txtDate.Value = DateTime.Now.ToString();
                txtBookingCode.Value = GenericMethod.GetGeneratedNumber();
                // departure date must be exceed from current date
                cvCurrentDate.ValueToCompare = DateTime.Now.ToShortDateString();

                try
                {
                    _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);
                    items = _proxy.GetEnumerationValues("Location");

                    foreach (ListItem item in items)
                    {
                        txtSourceLocation.Items.Add(item);
                        txtDestinationLocation.Items.Add(item);
                    }

                    _proxy.EndSession();
                }
                catch (Exception exp)
                {
                    GenericMethod.ShowException(this, exp.Message, exp.StackTrace);
                }
            }
            else if (Session["login"] == null)
                Response.Redirect("login.aspx", true);
        }

        protected void OnButtonProceed_Click(object sender, EventArgs e)
        {
            if (Session["login"] != null)
            {
                _user = (LoginCredential)Session["login"];
                _proxy = new DataServiceClient(ConfigurationManager.AppSettings["DataService"]);

                if (_proxy.IsValidLogin(_user.LoginId, _user.Password))
                {
                    Fare fare;
                    Decimal amount;
                    int[] total = { int.Parse(sltTotalAdult.Value),
                                    int.Parse(sltTotalChild.Value),
                                    int.Parse(sltTotalInfant.Value) };

                    fare = _proxy.GetFare(int.Parse(txtSourceLocation.Value), int.Parse(txtDestinationLocation.Value));
                    amount = _proxy.GetTotal(fare, total[0], total[1], total[2]);

                    Session["fare"] = fare;
                    Session["booking"] = GenerateXML(amount);
                    Session["adult"] = total[0].ToString();
                    Session["child"] = total[1].ToString();
                    Session["infant"] = total[2].ToString();
                    Response.Redirect("ticketing.aspx");
                }
            }
        }
        #endregion

        #region Method
        private string GenerateXML(Decimal amount)
        {
            string returnDate = DT_txtReturnDate.Text + " " + DT_tsReturnTime.Hour + ":" + DT_tsReturnTime.Minute
                                + ":" + DT_tsReturnTime.Second + " " + DT_tsReturnTime.AmPm;

            if (string.IsNullOrEmpty(DT_txtReturnDate.Text))
                returnDate = DBNull.Value.ToString();

            XElement element = new XElement("booking",
                                    new XAttribute("LoginId", _user.LoginId),
                                    new XAttribute("BookingDate", txtDate.Value),
                                    new XAttribute("BookingCode", txtBookingCode.Value),
                                    new XAttribute("TotalAdult", sltTotalAdult.Value),
                                    new XAttribute("TotalChild", sltTotalChild.Value),
                                    new XAttribute("TotalInfant", sltTotalInfant.Value),
                                    new XAttribute("SourceLocation", txtSourceLocation.Value),
                                    new XAttribute("DestinationLocation", txtDestinationLocation.Value),
                                    new XAttribute("DepartureDate", DT_txtDepartureDate.Text + " "
                                        + DT_tsDepartureTime.Hour + ":" + DT_tsDepartureTime.Minute + ":"
                                        + DT_tsDepartureTime.Second + " " + DT_tsDepartureTime.AmPm),
                                    new XAttribute("ReturnDate", returnDate),
                                    new XAttribute("Amount", amount.ToString())
                                    );

            return element.ToString(SaveOptions.DisableFormatting);
        }
        #endregion
    }
}