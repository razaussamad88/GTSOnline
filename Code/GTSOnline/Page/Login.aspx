<%@ Page Title="GTS Online - Login" Language="C#" MasterPageFile="~/MasterPage.Master"
    AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="GTSOnline.login"
    EnableViewState="false" %>

<asp:Content ID="cHead" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>
<asp:Content ContentPlaceHolderID="cphBody" runat="server">
    <h2>
        Login
    </h2>
    <div id="divLogin">
        <center>
            <asp:UpdatePanel ID="upLogin" runat="server">
                <Triggers>
                    <asp:AsyncPostBackTrigger ControlID="btnLogin" EventName="Click" />
                </Triggers>
                <ContentTemplate>
                    <table class="TableLogin">
                        <tr>
                            <td valign="top">
                                User ID
                            </td>
                            <td align="left">
                                <input type="text" id="txtLoginId" runat="server" maxlength="20" class="full-text" />
                                <asp:RequiredFieldValidator ID="rfvLoginId" runat="server" ErrorMessage="Login ID required"
                                    ControlToValidate="txtLoginId" CssClass="error">
                                </asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td valign="top">
                                Password
                            </td>
                            <td align="left">
                                <input type="password" id="txtPassword" runat="server" maxlength="20" class="full-text" />
                                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ErrorMessage="Password required"
                                    ControlToValidate="txtPassword" CssClass="error">
                                </asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                &nbsp;
                            </td>
                            <td>
                                <asp:Button ID="btnLogin" runat="server" OnClick="OnButtonLogin_Click" Text="Login"
                                    CssClass="right" />
                                <label id="lblMessage" runat="server" class="error">
                                </label>
                            </td>
                        </tr>
                    </table>
                </ContentTemplate>
            </asp:UpdatePanel>
            <a href="membership.aspx" class="membership-link">Get Membership</a>
        </center>
    </div>
</asp:Content>
