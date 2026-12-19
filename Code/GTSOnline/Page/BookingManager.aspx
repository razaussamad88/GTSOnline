<%@ Page Title="GTS Online - Booking Manager" Language="C#" MasterPageFile="~/MasterPage.Master"
    AutoEventWireup="true" CodeBehind="BookingManager.aspx.cs" Inherits="GTSOnline.Page.bookingManager" %>

<asp:Content ID="cHead" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>
<asp:Content ContentPlaceHolderID="cphBody" runat="server">
    <h2>
        Booking Manager
    </h2>
    <div id="divBookingManager">
        <asp:UpdatePanel ID="upBooking" runat="server" ChildrenAsTriggers="False" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:GridView ID="gvBooking" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None"
                    Width="100%" AllowPaging="True" AutoGenerateColumns="False" OnSelectedIndexChanging="OnGridViewBooking_SelectedIndexChanging"
                    DataKeyNames="BookingCode" OnRowDataBound="OnGridViewBooking_RowDataBound" CssClass="gridview-font"
                    BorderColor="#5d7b9d" BorderStyle="Solid" BorderWidth="1" OnPageIndexChanging="OnGridViewBooking_PageIndexChanging">
                    <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                    <EmptyDataTemplate>
                        <div class="gridview-emptydata">
                            No Booking Record Found!</div>
                    </EmptyDataTemplate>
                    <Columns>
                        <asp:CommandField ShowSelectButton="true" ButtonType="Image" SelectImageUrl="~/Image/Select.jpg" />
                        <asp:TemplateField>
                            <ItemTemplate>
                                <asp:ImageButton ID="lbtnBookingCancel" runat="server" CommandArgument='<%# Eval("BookingCode") %>'
                                    ImageUrl="~/Image/Delete.png" OnClick="OnLinkButtonBookingCancel_Click" ToolTip="Cancel Booking"
                                    CommandName="Cancel" CausesValidation="true" OnClientClick='<%# ShowAlert %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Booking Code" HeaderStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblBookingCode" runat="server" Text='<%# Bind("BookingCode") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Booking Date" HeaderStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblBookingDate" runat="server" Text='<%# Bind("BookingDate") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Departure Date" HeaderStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblDepartureDate" runat="server" Text='<%# Bind("DepartureDate") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Return Date" HeaderStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblReturnDate" runat="server" Text='<%# Bind("ReturnDate") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Adult" HeaderStyle-HorizontalAlign="Left" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblTotalAdult" runat="server" Text='<%# Bind("TotalAdult") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Child" HeaderStyle-HorizontalAlign="Left" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblTotalChild" runat="server" Text='<%# Bind("TotalChild") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Infant" HeaderStyle-HorizontalAlign="Left" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblTotalInfant" runat="server" Text='<%# Bind("TotalInfant") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Amount (PKR)" HeaderStyle-HorizontalAlign="Right" ItemStyle-HorizontalAlign="Right">
                            <ItemTemplate>
                                <asp:Label ID="lblBillingAmount" runat="server" Text='<%# ((Decimal)Eval("BillingAmount")).ToString("N2") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="From" HeaderStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblSourceLocation" runat="server" Text='<%# Bind("SourceLocation") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="To" HeaderStyle-HorizontalAlign="Left">
                            <ItemTemplate>
                                <asp:Label ID="lblDestinationLocation" runat="server" Text='<%# Bind("DestinationLocation") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Booking" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <img runat="server" id="imgIsCancelled" src='<%# ((bool)Eval("IsCancelled")?markCross:markTick) %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                    <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#515151" ForeColor="White" HorizontalAlign="Center" />
                    <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                    <SelectedRowStyle BackColor="#adc1db" ForeColor="#FFFFFF" />
                </asp:GridView>
            </ContentTemplate>
        </asp:UpdatePanel>
        <br />
        <br />
        <asp:UpdatePanel ID="upTicketing" runat="server" ChildrenAsTriggers="False" UpdateMode="Conditional">
            <ContentTemplate>
                <div id="divTicketList" runat="server" visible="false">
                    <asp:GridView ID="gvTicket" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None"
                        Width="80%" AllowPaging="True" AutoGenerateColumns="False" DataKeyNames="TicketNumber"
                        OnRowDataBound="OnGridViewTicket_RowDataBound" CssClass="gridview-font" HorizontalAlign="Center"
                        BorderColor="#88898b" BorderWidth="1" BorderStyle="Solid" OnPageIndexChanging="OnGridViewTicket_PageIndexChanging"
                        OnRowCancelingEdit="OnGridViewTicket_RowCancelingEdit">
                        <EmptyDataTemplate>
                            <div class="gridview-emptydata">
                                No Ticket Record Found!</div>
                        </EmptyDataTemplate>
                        <Columns>
                            <asp:TemplateField ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:ImageButton ID="lbtnTicketCancel" runat="server" CommandArgument='<%# Eval("TicketNumber") %>'
                                        ImageUrl="~/Image/Delete.png" OnClick="OnLinkButtonTicketCancel_Click" ToolTip="Cancel Ticket"
                                        CommandName="Cancel" CausesValidation="true" OnClientClick='<%# ShowAlert %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Flight #" HeaderStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="txtFlightNumber" runat="server" Text='<%# Bind("FlightNumber") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Ticket #" HeaderStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblTicketNumber" runat="server" Text='<%# Bind("TicketNumber") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="T-Type" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:Label ID="lblTicketType" runat="server" Text='<%# Bind("TicketType") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Passenger Name" HeaderStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblPassengerName" runat="server" Text='<%# Bind("PassengerName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Email" HeaderStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblEmail" runat="server" Text='<%# Bind("Email") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Contact" HeaderStyle-HorizontalAlign="Left">
                                <ItemTemplate>
                                    <asp:Label ID="lblContact" runat="server" Text='<%# Bind("Contact") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Booking" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <img runat="server" id="imgIsCancelled" src='<%# ((bool)Eval("IsCancelled")?markCross:markTick) %>' />
                                </ItemTemplate>
                                <HeaderStyle HorizontalAlign="Center" />
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>
                        </Columns>
                        <FooterStyle BackColor="#c3c5c9" Font-Bold="True" ForeColor="White" />
                        <HeaderStyle BackColor="#88898b" Font-Bold="True" ForeColor="White" />
                        <PagerStyle BackColor="#c3c5c9" ForeColor="#636466" Font-Bold="true" HorizontalAlign="Left" />
                        <RowStyle BackColor="#EFF3FB" />
                        <AlternatingRowStyle BackColor="White" />
                        <SelectedRowStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
                    </asp:GridView>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
</asp:Content>
