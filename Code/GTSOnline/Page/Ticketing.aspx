<%@ Page Title="GTS Online - Ticketing" Language="C#" MasterPageFile="~/MasterPage.Master"
    AutoEventWireup="true" CodeBehind="Ticketing.aspx.cs" Inherits="GTSOnline.ticketing" %>

<%@ Import Namespace="GTSOnline" %>
<asp:Content ID="cHead" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>
<asp:Content ContentPlaceHolderID="cphBody" runat="server">
    <h2>
        Ticketing
    </h2>
    <div id="divTicketing">
        <table border="0" cellpadding="0" cellspacing="0" class="booking-fare">
            <tr>
                <td colspan="2">
                    <h4>
                        Booking Fare
                        <asp:Label runat="server" ID="lblLocations" ForeColor="#27486b"></asp:Label></h4>
                </td>
            </tr>
            <tr>
                <td>
                    <span>Per Adult :</span>
                </td>
                <td>
                    <asp:Label runat="server" ID="lblPerAdult"></asp:Label>
                </td>
            </tr>
            <tr>
                <td>
                    <span>Per Child :</span>
                </td>
                <td>
                    <asp:Label runat="server" ID="lblPerChild"></asp:Label>
                </td>
            </tr>
            <tr>
                <td style="border-bottom: 1px solid #444">
                    <span>Per Infant :</span>
                </td>
                <td style="border-bottom: 1px solid #444">
                    <asp:Label runat="server" ID="lblPerInfant"></asp:Label>
                </td>
            </tr>
            <tr>
                <td>
                    <span>Taxes &amp; Fees :</span>
                </td>
                <td>
                    <asp:Label runat="server" ID="lblTax"></asp:Label>
                </td>
            </tr>
            <tr id="total">
                <td>
                    <span>Total Booking :</span>
                </td>
                <td>
                    <asp:Label runat="server" ID="lblTotal"></asp:Label>
                </td>
            </tr>
        </table>
        <div class="your-booking-code">
            <span>Your Booking Code is : </span>
            <asp:Label runat="server" ID="lblBookingCode" CssClass="highlight"></asp:Label>
        </div>
        <div id="divAdultTicket" runat="server" visible="false">
            <h3>
                Ticketing Information for Adult</h3>
            <asp:GridView ID="gvAdult" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None"
                Width="100%" AllowPaging="True" AutoGenerateColumns="False">
                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                <Columns>
                    <asp:TemplateField HeaderText="Flight #" HeaderStyle-HorizontalAlign="Left" HeaderStyle-Width="50px">
                        <ItemTemplate>
                            <asp:TextBox ID="txtFlightNumber" runat="server" Text='<%# Bind("FlightNumber") %>'
                                CssClass="generated-code auto-generated" Width="60" ReadOnly="true"></asp:TextBox>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Ticket #" HeaderStyle-HorizontalAlign="Left" HeaderStyle-Width="100px">
                        <ItemTemplate>
                            <asp:TextBox ID="txtTicketNumber" runat="server" Text='<%# Bind("TicketNumber") %>'
                                CssClass="generated-code auto-generated" ReadOnly="true" Width="100"></asp:TextBox>
                            <asp:HiddenField ID="txtTicketType" runat="server" Value='<%# Bind("TicketType") %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Passenger Name" HeaderStyle-HorizontalAlign="Left"
                        HeaderStyle-Width="180px">
                        <ItemTemplate>
                            <asp:TextBox ID="txtPassengerName" runat="server" Text='<%# Bind("PassengerName") %>'
                                MaxLength="50" Width="90%"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvPassengerName" runat="server" ErrorMessage="*"
                                ControlToValidate="txtPassengerName" CssClass="error">
                            </asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ControlToValidate="txtPassengerName" runat="server"
                                ValidationExpression="^([a-zA-Z ]+)$" ErrorMessage="Only Alphabets allowed" CssClass="error-float">
                            </asp:RegularExpressionValidator>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Contact" HeaderStyle-HorizontalAlign="Left" HeaderStyle-Width="100px">
                        <ItemTemplate>
                            <asp:TextBox ID="txtContact" runat="server" Text='<%# Bind("Contact") %>' MaxLength="14"
                                Width="90%"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvContact" runat="server" ErrorMessage="*" ControlToValidate="txtContact"
                                CssClass="error">
                            </asp:RequiredFieldValidator>
                            <asp:CompareValidator runat="server" ID="cvContact" ControlToValidate="txtContact"
                                Type="Integer" Operator="DataTypeCheck" ErrorMessage="Number Only" CssClass="error-float"></asp:CompareValidator>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Email" HeaderStyle-HorizontalAlign="Left" HeaderStyle-Width="120px">
                        <ItemTemplate>
                            <asp:TextBox ID="txtEmail" runat="server" Text='<%# Bind("Email") %>' CssClass="email"
                                Width="90%"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ErrorMessage="*" ControlToValidate="txtEmail"
                                CssClass="error">
                            </asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ControlToValidate="txtEmail" runat="server" ValidationExpression="^([a-zA-Z0-9_\-\.]+)@[a-z0-9-]+(\.[a-z0-9-]+)*(\.[a-z]{2,3})$"
                                ErrorMessage="Invalid Email" CssClass="error-float">
                            </asp:RegularExpressionValidator>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EditRowStyle BackColor="#999999" />
                <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
            </asp:GridView>
        </div>
        <div id="divChildTicket" runat="server" visible="false">
            <h3>
                Ticketing Information for Child</h3>
            <asp:GridView ID="gvChild" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None"
                Width="100%" AllowPaging="True" AutoGenerateColumns="False">
                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                <Columns>
                    <asp:TemplateField HeaderText="Flight #" HeaderStyle-HorizontalAlign="Left" HeaderStyle-Width="50px">
                        <ItemTemplate>
                            <asp:TextBox ID="txtFlightNumber" runat="server" Text='<%# Bind("FlightNumber") %>'
                                CssClass="generated-code auto-generated" Width="60" ReadOnly="true"></asp:TextBox>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Ticket #" HeaderStyle-HorizontalAlign="Left" HeaderStyle-Width="100px">
                        <ItemTemplate>
                            <asp:TextBox ID="txtTicketNumber" runat="server" Text='<%# Bind("TicketNumber") %>'
                                CssClass="generated-code auto-generated" ReadOnly="true" Width="100"></asp:TextBox>
                            <asp:HiddenField ID="txtTicketType" runat="server" Value='<%# Bind("TicketType") %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Passenger Name" HeaderStyle-HorizontalAlign="Left"
                        HeaderStyle-Width="180px">
                        <ItemTemplate>
                            <asp:TextBox ID="txtPassengerName" runat="server" Text='<%# Bind("PassengerName") %>'
                                MaxLength="50" Width="90%"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvPassengerName" runat="server" ErrorMessage="*"
                                ControlToValidate="txtPassengerName" CssClass="error">
                            </asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" ControlToValidate="txtPassengerName"
                                runat="server" ValidationExpression="^([a-zA-Z ]+)$" ErrorMessage="Only Alphabets allowed"
                                CssClass="error-float">
                            </asp:RegularExpressionValidator>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Contact" HeaderStyle-HorizontalAlign="Left" HeaderStyle-Width="100px">
                        <ItemTemplate>
                            <asp:TextBox ID="txtContact" runat="server" Text='<%# Bind("Contact") %>' MaxLength="14"
                                Width="90%"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvContact" runat="server" ErrorMessage="*" ControlToValidate="txtContact"
                                CssClass="error">
                            </asp:RequiredFieldValidator>
                            <asp:CompareValidator runat="server" ID="cvContact" ControlToValidate="txtContact"
                                Type="Integer" Operator="DataTypeCheck" ErrorMessage="Number Only" CssClass="error-float"></asp:CompareValidator>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Email" HeaderStyle-HorizontalAlign="Left" HeaderStyle-Width="120px">
                        <ItemTemplate>
                            <asp:TextBox ID="txtEmail" runat="server" Text='<%# Bind("Email") %>' CssClass="email"
                                Width="90%"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ErrorMessage="*" ControlToValidate="txtEmail"
                                CssClass="error">
                            </asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator3" ControlToValidate="txtEmail"
                                runat="server" ValidationExpression="^([a-zA-Z0-9_\-\.]+)@[a-z0-9-]+(\.[a-z0-9-]+)*(\.[a-z]{2,3})$"
                                ErrorMessage="Invalid Email" CssClass="error-float">
                            </asp:RegularExpressionValidator>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EditRowStyle BackColor="#999999" />
                <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
            </asp:GridView>
        </div>
        <div id="divInfantTicket" runat="server" visible="false">
            <h3>
                Ticketing Information for Infant</h3>
            <asp:GridView ID="gvInfant" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None"
                Width="100%" AllowPaging="True" AutoGenerateColumns="False">
                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                <Columns>
                    <asp:TemplateField HeaderText="Flight #" HeaderStyle-HorizontalAlign="Left" HeaderStyle-Width="50px">
                        <ItemTemplate>
                            <asp:TextBox ID="txtFlightNumber" runat="server" Text='<%# Bind("FlightNumber") %>'
                                CssClass="generated-code auto-generated" Width="60" ReadOnly="true"></asp:TextBox>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Ticket #" HeaderStyle-HorizontalAlign="Left" HeaderStyle-Width="100px">
                        <ItemTemplate>
                            <asp:TextBox ID="txtTicketNumber" runat="server" Text='<%# Bind("TicketNumber") %>'
                                CssClass="generated-code auto-generated" ReadOnly="true" Width="100"></asp:TextBox>
                            <asp:HiddenField ID="txtTicketType" runat="server" Value='<%# Bind("TicketType") %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Passenger Name" HeaderStyle-HorizontalAlign="Left"
                        HeaderStyle-Width="180px">
                        <ItemTemplate>
                            <asp:TextBox ID="txtPassengerName" runat="server" Text='<%# Bind("PassengerName") %>'
                                MaxLength="50" Width="90%"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvPassengerName" runat="server" ErrorMessage="*"
                                ControlToValidate="txtPassengerName" CssClass="error">
                            </asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" ControlToValidate="txtPassengerName"
                                runat="server" ValidationExpression="^([a-zA-Z ]+)$" ErrorMessage="Only Alphabets allowed"
                                CssClass="error-float">
                            </asp:RegularExpressionValidator>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Contact" HeaderStyle-HorizontalAlign="Left" HeaderStyle-Width="100px">
                        <ItemTemplate>
                            <asp:TextBox ID="txtContact" runat="server" Text='<%# Bind("Contact") %>' MaxLength="14"
                                Width="90%"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvContact" runat="server" ErrorMessage="*" ControlToValidate="txtContact"
                                CssClass="error">
                            </asp:RequiredFieldValidator>
                            <asp:CompareValidator runat="server" ID="cvContact" ControlToValidate="txtContact"
                                Type="Integer" Operator="DataTypeCheck" ErrorMessage="Number Only" CssClass="error-float"></asp:CompareValidator>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Email" HeaderStyle-HorizontalAlign="Left" HeaderStyle-Width="120px">
                        <ItemTemplate>
                            <asp:TextBox ID="txtEmail" runat="server" Text='<%# Bind("Email") %>' CssClass="email"
                                Width="90%"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ErrorMessage="*" ControlToValidate="txtEmail"
                                CssClass="error">
                            </asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator4" ControlToValidate="txtEmail"
                                runat="server" ValidationExpression="^([a-zA-Z0-9_\-\.]+)@[a-z0-9-]+(\.[a-z0-9-]+)*(\.[a-z]{2,3})$"
                                ErrorMessage="Invalid Email" CssClass="error-float">
                            </asp:RegularExpressionValidator>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EditRowStyle BackColor="#999999" />
                <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
            </asp:GridView>
        </div>
        <br />
        <br />
        <input type="button" onclick="window.location='home.aspx'" value="Cancel" />
        <asp:Button ID="btnConfirm" runat="server" Text="Confirm" OnClick="OnButtonConfirm_Click"
            ToolTip="Click here for ticket confirmation" />
    </div>
</asp:Content>
