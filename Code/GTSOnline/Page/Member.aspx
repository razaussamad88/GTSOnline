<%@ Page Title="GTS Online - Member" Language="C#" MasterPageFile="~/MasterPage.Master"
    AutoEventWireup="true" CodeBehind="Member.aspx.cs" Inherits="GTSOnline.member"
    EnableViewState="true" ViewStateMode="Enabled" ViewStateEncryptionMode="Always" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<asp:Content ID="cHead" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>
<asp:Content ContentPlaceHolderID="cphBody" runat="server">
    <h2>
        Welcome
        <label id="lblMemberName" runat="server">
        </label>
    </h2>
    <div id="divMember">
        <asp:LinkButton ID="lbtnUpdateItem" runat="server" CommandName="UpdateItem" Text="Update"
            OnClick="OnLinkButtonUpdateItem_Click" Visible="false"></asp:LinkButton>
        <asp:LinkButton ID="lbtnCancelItem" runat="server" CommandName="CancelItem" Text="Cancel"
            OnClick="OnLinkButtonCancelItem_Click" Visible="false"></asp:LinkButton>
        <asp:LinkButton ID="lbtnEditItem" runat="server" CommandName="EditItem" Text="Edit"
            OnClick="OnLinkButtonEditItem_Click" Visible="true"></asp:LinkButton>
        <asp:DetailsView ID="dvMember" runat="server" CellPadding="4" ForeColor="#333333"
            GridLines="None" Height="50px" Width="500px" AutoGenerateRows="False" HorizontalAlign="Center"
            DataKeyNames="pkMemberId" OnItemUpdating="OnDetailsViewMember_ItemUpdating">
            <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
            <CommandRowStyle BackColor="#E2DED6" Font-Bold="True" />
            <EditRowStyle BackColor="#e2ded5" />
            <FieldHeaderStyle BackColor="#E9ECF1" Font-Bold="True" />
            <Fields>
                <asp:TemplateField HeaderText="Login ID" ControlStyle-Width="200px">
                    <EditItemTemplate>
                        <asp:Label ID="lblLoginId" runat="server" Text='<%# Bind("LoginId") %>'></asp:Label>
                        <asp:HiddenField ID="hfPkMemberId" Value='<%# Bind("pkMemberId") %>' runat="server" />
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblLoginId" runat="server" Text='<%# Bind("LoginId") %>'></asp:Label>
                        <asp:HiddenField ID="hfPkMemberId" Value='<%# Bind("pkMemberId") %>' runat="server" />
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Member Since">
                    <EditItemTemplate>
                        <asp:Label ID="lblCreatedDate" runat="server" Text='<%# Bind("CreatedDate", "{0:MMMM dd, yyyy hh:mm:ss tt}") %>'></asp:Label>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblCreatedDate" runat="server" Text='<%# Bind("CreatedDate", "{0:MMMM dd, yyyy hh:mm:ss tt}") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Member Full Name">
                    <EditItemTemplate>
                        <asp:TextBox ID="txtMemberFullName" runat="server" Text='<%# Bind("MemberFullName") %>'
                            MaxLength="50" CssClass="full-text"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvFullName" Display="Dynamic" runat="server" ErrorMessage="*"
                            ControlToValidate="txtMemberFullName" CssClass="required">
                        </asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator2" ControlToValidate="txtMemberFullName"
                            runat="server" ValidationExpression="^([a-zA-Z ]+)$" ErrorMessage="Number not allowed"
                            Display="Dynamic" CssClass="error">
                        </asp:RegularExpressionValidator>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblMemberFullName" runat="server" Text='<%# Bind("MemberFullName") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Date Of Birth">
                    <EditItemTemplate>
                        <asp:TextBox ID="txtDateOfBirth" runat="server" Text='<%# Bind("DateOfBirth", "{0:M/dd/yyyy}") %>'
                            CssClass="full-text"></asp:TextBox>
                        <asp:CalendarExtender ID="ceDateOfBirth" runat="server" TargetControlID="txtDateOfBirth">
                        </asp:CalendarExtender>
                        <asp:RequiredFieldValidator ID="rfvDateOfBirth" runat="server" ErrorMessage="*" ControlToValidate="txtDateOfBirth"
                            CssClass="required">
                        </asp:RequiredFieldValidator>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblDateOfBirth" runat="server" Text='<%# Bind("DateOfBirth", "{0:MMMM dd, yyyy}") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Gender">
                    <EditItemTemplate>
                        <asp:DropDownList ID="ddlGender" AppendDataBoundItems="true" runat="server" Width="141"
                            OnSelectedIndexChanged="OnDropDownGender_SelectedIndexChanged" DataValueField='<%# Bind("Gender") %>'>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvGender" runat="server" ErrorMessage="*" ControlToValidate="ddlGender"
                            InitialValue="[Select]" CssClass="required"></asp:RequiredFieldValidator>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblGender" runat="server" Text='<%# Bind("Gender") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Marital Status">
                    <EditItemTemplate>
                        <asp:DropDownList ID="ddlMaritalStatus" AppendDataBoundItems="true" runat="server"
                            Width="141" OnSelectedIndexChanged="OnDropDownMaritalStatus_SelectedIndexChanged"
                            DataValueField='<%# Bind("MaritalStatus") %>'>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvMaritalStatus" runat="server" ErrorMessage="*"
                            ControlToValidate="ddlMaritalStatus" InitialValue="[Select]" CssClass="required">
                        </asp:RequiredFieldValidator>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblMaritalStatus" runat="server" Text='<%# Bind("MaritalStatus") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Contact">
                    <EditItemTemplate>
                        <asp:TextBox ID="txtContact" runat="server" Text='<%# Bind("Contact") %>' MaxLength="14"
                            CssClass="full-text"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvContact" runat="server" ErrorMessage="*" ControlToValidate="txtContact"
                            CssClass="required">
                        </asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvContact" runat="server" ErrorMessage="Number Only" ControlToValidate="txtContact"
                            Operator="DataTypeCheck" Type="Integer" CssClass="error">
                        </asp:CompareValidator>
                        <br />
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblContact" runat="server" Text='<%# Bind("Contact") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Email">
                    <EditItemTemplate>
                        <asp:TextBox ID="txtEmail" runat="server" Text='<%# Bind("Email") %>' MaxLength="50"
                            CssClass="full-text"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ErrorMessage="*" ControlToValidate="txtEmail"
                            CssClass="required">
                        </asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" ControlToValidate="txtEmail"
                            runat="server" ValidationExpression="^([a-zA-Z0-9_\-\.]+)@[a-z0-9-]+(\.[a-z0-9-]+)*(\.[a-z]{2,3})$"
                            ErrorMessage="Invalid Email" CssClass="error">
                        </asp:RegularExpressionValidator>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblEmail" runat="server" Text='<%# Bind("Email") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Last Login Time">
                    <EditItemTemplate>
                        <asp:Label ID="lblLastLogin" runat="server" Text='<%# Bind("LastLogin", "{0:MMMM dd, yyyy hh:mm:ss tt}") %>'></asp:Label>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblLastLogin" runat="server" Text='<%# Bind("LastLogin", "{0:MMMM dd, yyyy hh:mm:ss tt}") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Fields>
            <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
        </asp:DetailsView>
    </div>
</asp:Content>
