<%@ Page Title="GTS Online - Booking" Language="C#" MasterPageFile="~/MasterPage.Master"
    AutoEventWireup="true" CodeBehind="Booking.aspx.cs" Inherits="GTSOnline.booking" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Import Namespace="GTSOnline" %>
<%@ Import Namespace="System" %>
<%@ Register Assembly="TimePicker" Namespace="MKB.TimePicker" TagPrefix="MKB" %>
<asp:Content ID="cHead" ContentPlaceHolderID="cphHead" runat="server">
    <script src="../JS/Booking.js" type="text/javascript"></script>
    <script type="text/javascript">
        function GetItemList() {
            var MAX = 9;
            var oAdult = document.getElementById('<%= sltTotalAdult.ClientID %>');
            var oChild = document.getElementById('<%= sltTotalChild.ClientID %>');
            var oInfant = document.getElementById('<%= sltTotalInfant.ClientID %>');
            var iSelectedValue = oAdult.options[oAdult.selectedIndex].value;

            // as much as adult
            RefreshList(oInfant, iSelectedValue, true);

            // no adult and exist
            if (iSelectedValue == 0)
                RefreshList(oChild, MAX, false);
            // some adult exist
            else if (iSelectedValue < MAX)
                RefreshList(oChild, MAX - iSelectedValue, true);
            // all adult exist
            else if (iSelectedValue == MAX)
                RefreshList(oChild, 0, true);
        }
    </script>
</asp:Content>
<asp:Content ContentPlaceHolderID="cphBody" runat="server">
    <h2>
        Booking</h2>
    <div id="divBooking">
        <br />
        <fieldset>
            <legend>Personal Information</legend>
            <asp:UpdatePanel ID="upBooking" runat="server">
                <Triggers>
                    <asp:AsyncPostBackTrigger ControlID="btnProceed" EventName="Click" />
                </Triggers>
                <ContentTemplate>
                    <table class="booking-info-table">
                        <tr>
                            <td>
                                Booking Code
                            </td>
                            <td>
                                <input type="text" runat="server" id="txtBookingCode" class="highlight" style="width: 118px" />
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 150px">
                                Booking Date
                            </td>
                            <td>
                                <input type="text" runat="server" id="txtDate" class="generated-date full-text" />
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Total Adult
                            </td>
                            <td>
                                <select id="sltTotalAdult" runat="server" onchange="GetItemList()">
                                    <option selected="selected" value="1">1</option>
                                    <option value="2">2</option>
                                    <option value="3">3</option>
                                    <option value="4">4</option>
                                    <option value="5">5</option>
                                    <option value="6">6</option>
                                    <option value="7">7</option>
                                    <option value="8">8</option>
                                    <option value="9">9</option>
                                </select>
                                <span class="age-limit">(+12 Year)</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Total Child
                            </td>
                            <td>
                                <select id="sltTotalChild" runat="server">
                                    <option selected="selected" value="0">0</option>
                                    <option value="1">1</option>
                                    <option value="2">2</option>
                                    <option value="3">3</option>
                                    <option value="4">4</option>
                                    <option value="5">5</option>
                                    <option value="6">6</option>
                                    <option value="7">7</option>
                                    <option value="8">8</option>
                                </select>
                                <span class="age-limit">(2-11 Year)</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Total Infant
                            </td>
                            <td>
                                <select id="sltTotalInfant" runat="server">
                                    <option selected="selected" value="0">0</option>
                                    <option value="1">1</option>
                                </select>
                                <span class="age-limit">(<2 Year)</span>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                From
                            </td>
                            <td>
                                <select runat="server" id="txtSourceLocation" style="width: 96px">
                                </select>
                                <asp:RequiredFieldValidator ID="rfvSourceLocation" runat="server" ErrorMessage="*"
                                    ControlToValidate="txtSourceLocation" InitialValue="-1" CssClass="required">
                                </asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                To
                            </td>
                            <td>
                                <select runat="server" id="txtDestinationLocation" style="width: 96px">
                                </select>
                                <asp:RequiredFieldValidator ID="rfvDestinationLocation" runat="server" ErrorMessage="*"
                                    ControlToValidate="txtDestinationLocation" InitialValue="-1" CssClass="required">
                                </asp:RequiredFieldValidator>
                                <br />
                                <asp:CompareValidator runat="server" ID="cv" ControlToValidate="txtSourceLocation"
                                    ControlToCompare="txtDestinationLocation" Operator="NotEqual" ErrorMessage="Different Locations"
                                    CssClass="error"></asp:CompareValidator>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Departure Date
                            </td>
                            <td>
                                <asp:TextBox runat="server" ID="DT_txtDepartureDate" Style="width: 96px"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvDepartureDate" runat="server" ErrorMessage="*"
                                    ControlToValidate="DT_txtDepartureDate" CssClass="required">
                                </asp:RequiredFieldValidator>
                                <MKB:TimeSelector ID="DT_tsDepartureTime" runat="server" CssClass="timepicker-item">
                                </MKB:TimeSelector>
                                <asp:CalendarExtender ID="ceDepartureDate" runat="server" TargetControlID="DT_txtDepartureDate">
                                </asp:CalendarExtender>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Return Date
                            </td>
                            <td>
                                <asp:TextBox runat="server" ID="DT_txtReturnDate" Style="width: 96px"></asp:TextBox>
                                <a href="#" class="clear-date" onclick='javascript:document.getElementById("<%= DT_txtReturnDate.ClientID %>").value = ""'>
                                    Clear</a>
                                <MKB:TimeSelector ID="DT_tsReturnTime" runat="server" Font-Size="9" CssClass="timepicker-item">
                                </MKB:TimeSelector>
                                <asp:CalendarExtender ID="ceReturnDate" runat="server" TargetControlID="DT_txtReturnDate">
                                </asp:CalendarExtender>
                                <br />
                                <asp:CompareValidator ID="cvDepartureDate" runat="server" ErrorMessage="Return Date must be Greater"
                                    ControlToValidate="DT_txtDepartureDate" ControlToCompare="DT_txtReturnDate" Operator="LessThanEqual"
                                    CssClass="error" Type="Date">
                                </asp:CompareValidator>
                                <asp:CompareValidator ID="cvCurrentDate" runat="server" ErrorMessage="Departure Date must be valid"
                                    ControlToValidate="DT_txtDepartureDate" Operator="GreaterThanEqual" CssClass="error"
                                    Type="Date">
                                </asp:CompareValidator>
                                <asp:TextBox ID="hfTodayDate" runat="server" Visible="false"></asp:TextBox>
                            </td>
                        </tr>
                    </table>
                    </fieldset>
                    <input type="button" id="btnCancel" value="Cancel" onclick="window.location='home.aspx'" />
                    <asp:Button ID="btnProceed" runat="server" Text="Proceed" OnClick="OnButtonProceed_Click"
                        ToolTip="Click here to proceed the booking" />
                </ContentTemplate>
            </asp:UpdatePanel>
        </fieldset>
    </div>
</asp:Content>
