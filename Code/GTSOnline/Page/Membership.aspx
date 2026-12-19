<%@ Page Title="GTS Online - Membership Form" Language="C#" MasterPageFile="~/MasterPage.Master"
    AutoEventWireup="true" CodeBehind="Membership.aspx.cs" Inherits="GTSOnline.membership" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<asp:Content ID="cHead" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>
<asp:Content ContentPlaceHolderID="cphBody" runat="server">
    <h2>
        Membership Form</h2>
    <div id="divMembership">
        <br />
        <asp:UpdatePanel ID="upMembership" runat="server">
            <ContentTemplate>
                <fieldset>
                    <legend>Personal Information</legend>
                    <table class="membership-info-table">
                        <tr>
                            <td>
                                Full Name
                            </td>
                            <td>
                                <input type="text" id="txtFullName" runat="server" maxlength="50" class="full-text" />
                                <asp:RequiredFieldValidator ID="rfvFullName" Display="Dynamic" runat="server" ErrorMessage="*"
                                    ControlToValidate="txtFullName" CssClass="required">
                                </asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ControlToValidate="txtFullName" runat="server" ValidationExpression="^([a-zA-Z ]+)$"
                                    ErrorMessage="Number not allowed" Display="Dynamic" CssClass="error-float">
                                </asp:RegularExpressionValidator>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Date of Birth
                            </td>
                            <td>
                                <asp:TextBox runat="server" ID="txtDateOfBirth" CssClass="full-text"></asp:TextBox>
                                <asp:CalendarExtender ID="ceDateOfBirth" runat="server" TargetControlID="txtDateOfBirth">
                                </asp:CalendarExtender>
                                <asp:RequiredFieldValidator ID="rfvDateOfBirth" runat="server" ErrorMessage="*" ControlToValidate="txtDateOfBirth"
                                    CssClass="required"></asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Gender
                            </td>
                            <td>
                                <select id="txtGender" runat="server" style="width: 161px">
                                </select>
                                <asp:RequiredFieldValidator ID="rfvGender" runat="server" ErrorMessage="*" ControlToValidate="txtGender"
                                    InitialValue="-1" CssClass="required"></asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Marital Status
                            </td>
                            <td>
                                <select id="txtMaritalStatus" runat="server" style="width: 161px">
                                </select>
                                <asp:RequiredFieldValidator ID="rfvMaritalStatus" runat="server" ErrorMessage="*"
                                    ControlToValidate="txtMaritalStatus" InitialValue="-1" CssClass="required">
                                </asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Contact
                            </td>
                            <td>
                                <input type="text" id="txtContact" runat="server" maxlength="14" class="full-text" />
                                <asp:RequiredFieldValidator ID="rfvContact" runat="server" ErrorMessage="*" ControlToValidate="txtContact"
                                    CssClass="required">
                                </asp:RequiredFieldValidator>
                                <asp:CompareValidator ID="cvContact" runat="server" ErrorMessage="Number Only" ControlToValidate="txtContact"
                                    Operator="DataTypeCheck" Type="Double" CssClass="error">
                                </asp:CompareValidator>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Email
                            </td>
                            <td>
                                <input type="text" id="txtEmail" runat="server" maxlength="50" class="full-text" />
                                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ErrorMessage="*" ControlToValidate="txtEmail"
                                    CssClass="required">
                                </asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ControlToValidate="txtEmail" runat="server" ValidationExpression="^([a-zA-Z0-9_\-\.]+)@[a-z0-9-]+(\.[a-z0-9-]+)*(\.[a-z]{2,3})$"
                                    ErrorMessage="Invalid Email" CssClass="error">
                                </asp:RegularExpressionValidator>
                            </td>
                        </tr>
                    </table>
                </fieldset>
                <fieldset>
                    <legend>Account Information</legend>
                    <table class="membership-info-table">
                        <tr>
                            <td>
                                Login ID
                            </td>
                            <td>
                                <input type="text" id="txtLoginId" runat="server" maxlength="20" class="full-text" />
                                <asp:RequiredFieldValidator ID="rfvLoginId" runat="server" ErrorMessage="*" ControlToValidate="txtLoginId"
                                    CssClass="required">
                                </asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="revLoginId" ControlToValidate="txtLoginId"
                                    runat="server" ValidationExpression="^([a-zA-Z0-9]+)$" ErrorMessage="Only AlphaNumeric characters are allowed"
                                    CssClass="error-float" Display="Dynamic">
                                </asp:RegularExpressionValidator>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Password
                            </td>
                            <td>
                                <input type="password" id="txtPassword" runat="server" maxlength="20" class="full-text" />
                                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ErrorMessage="*" ControlToValidate="txtPassword"
                                    CssClass="required">
                                </asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Confirm Password
                            </td>
                            <td>
                                <input type="password" id="txtConfirmPassword" runat="server" maxlength="20" class="full-text" />
                                <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" ErrorMessage="*"
                                    ControlToValidate="txtConfirmPassword" CssClass="required">
                                </asp:RequiredFieldValidator>
                                <br />
                                <asp:CompareValidator ID="cvConfirmPassword" runat="server" ErrorMessage="Unmatched Password"
                                    ControlToValidate="txtConfirmPassword" ControlToCompare="txtPassword" CssClass="error">
                                </asp:CompareValidator>
                            </td>
                        </tr>
                    </table>
                </fieldset>
                <input type="button" id="btnCancel" value="Cancel" onclick="window.location='home.aspx'" />
                <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="OnButtonSubmit_Click"
                    ToolTip="Click here to submit the membership information" />
            </ContentTemplate>
            <Triggers>
                <asp:AsyncPostBackTrigger ControlID="btnSubmit" EventName="Click" />
            </Triggers>
        </asp:UpdatePanel>
    </div>
</asp:Content>
