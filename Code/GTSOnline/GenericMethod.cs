// *******************************************************************************
// Module       : GenericMethod.cs
// Created By   : Raza us Samad (raza)
// Created On   : 10-Nov-2011
// Description  : This class is for GenericMethod
//
// **************************** Modification History *****************************
// Who          Date			Description
// *******************************************************************************
// 
// *******************************************************************************

using System;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Reflection;
using UI = System.Web.UI;

using log4net;

namespace GTSOnline
{
    public class GenericMethod
    {
        #region Member Variable
        private static readonly ILog log = LogManager.GetLogger(MethodBase.GetCurrentMethod().DeclaringType);
        #endregion

        #region Method
        public static string GetGeneratedNumber()
        {
            string number = "";
            for (int i = 0; i < 4; i++)
                number += Guid.NewGuid().ToString().Substring(0, 4);

            return number.Substring(0, 11).ToUpper();
        }

        public static void ShowMessageBox(UI.Page page, string message)
        {
            page.ClientScript.RegisterStartupScript(page.GetType(), "messageBox", "alert('" + message + "')", true);
        }

        public static void ShowException(UI.Page page, string message, string stacktrace)
        {
            log.ErrorFormat("Message: " + message + " | StackTrace: " + stacktrace);
            page.ClientScript.RegisterStartupScript(page.GetType(), "messageBox", "alert('" + message + "')", true);
        }

        public static void LogException(UI.Page page, string message, string stacktrace)
        {
            log.ErrorFormat("Message: " + message + " | StackTrace: " + stacktrace);
        }

        public static HtmlGenericControl GeneratedFieldSet(string legendName)
        {
            HtmlGenericControl fieldSet = new HtmlGenericControl("fieldset");
            HtmlGenericControl legend = new HtmlGenericControl("legend");

            legend.Controls.Add(new UI.LiteralControl(legendName));
            fieldSet.Controls.Add(legend);
            fieldSet.Controls.Add(GeneratedTable());

            return fieldSet;
        }

        public static void ShowMessageByCookie(UI.Page page, string cookieName, string onSuccessMessage, string onFailureMessage)
        {
            if (page.Request.Cookies[cookieName] != null && !string.IsNullOrEmpty(page.Request.Cookies[cookieName].Value))
            {
                switch (bool.Parse(page.Request.Cookies[cookieName].Value))
                {
                    case true:
                        ShowMessageBox(page, onSuccessMessage);
                        break;
                    case false:
                        ShowMessageBox(page, onFailureMessage);
                        break;
                }

                page.Response.Cookies[cookieName].Expires = DateTime.Now.AddDays(-1);
                //page.Response.Cookies.Remove(cookieName);
            }
        }

        private static Table GeneratedTable()
        {
            string[] labelName = { "Ticket Number", "Full Name", "Contact", "Email" };

            Table table = new Table();
            HtmlInputText input;
            TableRow row;
            TableCell cell;
            bool flag = true;

            table.CssClass = "ticketing-info-table";

            for (int i = 0; i < 4; i++)
            {
                row = new TableRow();

                cell = new TableCell();
                cell.Text = labelName[i];
                row.Cells.Add(cell);

                if (flag)
                {
                    TextBox textbox = new TextBox();
                    textbox.Text = GenericMethod.GetGeneratedNumber();
                    textbox.ReadOnly = true;
                    cell = new TableCell();
                    cell.CssClass = "generated-code";
                    flag = false;
                    cell.Controls.Add(textbox);
                    row.Cells.Add(cell);
                }
                else
                {
                    cell = new TableCell();
                    input = new HtmlInputText("text");
                    cell.Controls.Add(input);
                    row.Cells.Add(cell);
                }

                table.Controls.Add(row);
            }

            return table;
        }
        #endregion
    }
}