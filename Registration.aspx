<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Registration.aspx.cs" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .registration-container {
            max-width: 500px;
            margin: 50px auto;
            padding: 30px;
            font-family: Arial, sans-serif;
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        
        .registration-header {
            text-align: center;
            margin-bottom: 30px;
            color: #2c3e50;
            border-bottom: 3px solid #3498db;
            padding-bottom: 10px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #34495e;
            font-size: 14px;
        }
        
        .form-group input, .form-group select {
            padding: 12px;
            border: 2px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
            transition: border-color 0.3s, box-shadow 0.3s;
            box-sizing: border-box;
        }
        
        .form-group input:focus, .form-group select:focus {
            outline: none;
            border-color: #3498db;
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
        }
        
        .btn-register {
            width: 100%;
            background: #27ae60;
            color: white;
            padding: 14px;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.2s;
            margin-top: 10px;
        }
        
        .btn-register:hover {
            background: #229954;
            transform: translateY(-1px);
        }
        
        .btn-clear {
            width: 100%;
            background: #95a5a6;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
            transition: background-color 0.3s;
            margin-top: 10px;
        }
        
        .btn-clear:hover {
            background: #7f8c8d;
        }
        
        .validation-message {
            color: #e74c3c;
            font-size: 12px;
            margin-top: 5px;
            display: block;
        }
        
        .success-message {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
            padding: 15px;
            border-radius: 6px;
            margin-bottom: 20px;
            text-align: center;
        }
        
        .error-message {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
            padding: 15px;
            border-radius: 6px;
            margin-bottom: 20px;
            text-align: center;
        }
        
        .form-row {
            display: flex;
            gap: 15px;
        }
        
        .form-row .form-group {
            flex: 1;
        }
        
        .password-strength {
            margin-top: 5px;
            font-size: 11px;
            color: #7f8c8d;
        }
        
        .required-field::after {
            content: " *";
            color: #e74c3c;
        }
        
        .login-link {
            text-align: center;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #eee;
        }
        
        .login-link a {
            color: #3498db;
            text-decoration: none;
        }
        
        .login-link a:hover {
            text-decoration: underline;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="registration-container">
        <div class="registration-header">
            <h2>Create Your Account</h2>
            <p></p>
        </div>

        <!-- Message Label for Success/Error Messages -->
        <asp:Label ID="lblMessage" runat="server" Visible="false" />
        
        <div class="form-row">
            <div class="form-group">
                <asp:Label Text="First Name:" CssClass="required-field" runat="server" AssociatedControlID="txtFirstName" />
                <asp:TextBox ID="txtFirstName" runat="server" placeholder="Enter first name"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" 
                    ControlToValidate="txtFirstName" 
                    ErrorMessage="First name is required" 
                    CssClass="validation-message" 
                    Display="Dynamic" />
            </div>
            
            <div class="form-group">
                <asp:Label Text="Last Name:" CssClass="required-field" runat="server" AssociatedControlID="txtLastName" />
                <asp:TextBox ID="txtLastName" runat="server" placeholder="Enter last name"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvLastName" runat="server" 
                    ControlToValidate="txtLastName" 
                    ErrorMessage="Last name is required" 
                    CssClass="validation-message" 
                    Display="Dynamic" />
            </div>
        </div>

        <div class="form-group">
            <asp:Label Text="Username:" CssClass="required-field" runat="server" AssociatedControlID="txtUsername" />
            <asp:TextBox ID="txtUsername" runat="server" placeholder="Choose a username"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvUsername" runat="server" 
                ControlToValidate="txtUsername" 
                ErrorMessage="Username is required" 
                CssClass="validation-message" 
                Display="Dynamic" />
            <asp:RegularExpressionValidator ID="revUsername" runat="server" 
                ControlToValidate="txtUsername" 
                ErrorMessage="Username must be 3-20 characters, letters and numbers only" 
                ValidationExpression="^[a-zA-Z0-9]{3,20}$" 
                CssClass="validation-message" 
                Display="Dynamic" />
        </div>

        <div class="form-group">
            <asp:Label Text="Email Address:" CssClass="required-field" runat="server" AssociatedControlID="txtEmail" />
            <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" placeholder="Enter your email address"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                ControlToValidate="txtEmail" 
                ErrorMessage="Email address is required" 
                CssClass="validation-message" 
                Display="Dynamic" />
            <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                ControlToValidate="txtEmail" 
                ErrorMessage="Please enter a valid email address" 
                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" 
                CssClass="validation-message" 
                Display="Dynamic" />
        </div>

        <div class="form-group">
            <asp:Label Text="Phone Number:" CssClass="required-field" runat="server" AssociatedControlID="txtPhone" />
            <asp:TextBox ID="txtPhone" runat="server" placeholder="Enter 10-digit phone number"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvPhone" runat="server" 
                ControlToValidate="txtPhone" 
                ErrorMessage="Phone number is required" 
                CssClass="validation-message" 
                Display="Dynamic" />
            <asp:RegularExpressionValidator ID="revPhone" runat="server" 
                ControlToValidate="txtPhone" 
                ErrorMessage="Please enter a valid 10-digit phone number" 
                ValidationExpression="^[0-9]{10}$" 
                CssClass="validation-message" 
                Display="Dynamic" />
        </div>

        <div class="form-row">
            <div class="form-group">
                <asp:Label Text="Password:" CssClass="required-field" runat="server" AssociatedControlID="txtPassword" />
                <asp:TextBox ID="txtPassword" TextMode="Password" runat="server" placeholder="Enter password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                    ControlToValidate="txtPassword" 
                    ErrorMessage="Password is required" 
                    CssClass="validation-message" 
                    Display="Dynamic" />
                <asp:RegularExpressionValidator ID="revPassword" runat="server" 
                    ControlToValidate="txtPassword" 
                    ErrorMessage="Password must be 6-20 characters with letters and numbers" 
                    ValidationExpression="^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@$!%*#?&]{6,20}$" 
                    CssClass="validation-message" 
                    Display="Dynamic" />
                <div class="password-strength">Password must contain at least 6 characters with letters and numbers</div>
            </div>

            <div class="form-group">
                <asp:Label Text="Confirm Password:" CssClass="required-field" runat="server" AssociatedControlID="txtConfirmPassword" />
                <asp:TextBox ID="txtConfirmPassword" TextMode="Password" runat="server" placeholder="Confirm password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" 
                    ControlToValidate="txtConfirmPassword" 
                    ErrorMessage="Please confirm your password" 
                    CssClass="validation-message" 
                    Display="Dynamic" />
                <asp:CompareValidator ID="cvPassword" runat="server" 
                    ControlToValidate="txtConfirmPassword" 
                    ControlToCompare="txtPassword" 
                    ErrorMessage="Passwords do not match" 
                    CssClass="validation-message" 
                    Display="Dynamic" />
            </div>
        </div>

        <div class="form-group">
            <asp:Label Text="Date of Birth:" CssClass="required-field" runat="server" AssociatedControlID="txtDateOfBirth" />
            <asp:TextBox ID="txtDateOfBirth" TextMode="Date" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvDateOfBirth" runat="server" 
                ControlToValidate="txtDateOfBirth" 
                ErrorMessage="Date of birth is required" 
                CssClass="validation-message" 
                Display="Dynamic" />
        </div>

        <div class="form-group">
            <asp:Label Text="Gender:" CssClass="required-field" runat="server" AssociatedControlID="ddlGender" />
            <asp:DropDownList ID="ddlGender" runat="server">
                <asp:ListItem Value="" Text="-- Select Gender --" />
                <asp:ListItem Value="Male" Text="Male" />
                <asp:ListItem Value="Female" Text="Female" />
                <asp:ListItem Value="Other" Text="Other" />
            </asp:DropDownList>
            <asp:RequiredFieldValidator ID="rfvGender" runat="server" 
                ControlToValidate="ddlGender" 
                InitialValue="" 
                ErrorMessage="Please select your gender" 
                CssClass="validation-message" 
                Display="Dynamic" />
        </div>

        <div class="form-group">
            <asp:Label Text="City:" CssClass="required-field" runat="server" AssociatedControlID="txtCity" />
            <asp:TextBox ID="txtCity" runat="server" placeholder="Enter your city"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvCity" runat="server" 
                ControlToValidate="txtCity" 
                ErrorMessage="City is required" 
                CssClass="validation-message" 
                Display="Dynamic" />
        </div>
                <div class="form-group">
            <asp:Button ID="btnRegister" runat="server" Text="Register" OnClick="btnRegister_Click" CssClass="btn" Width="127px" />
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" CssClass="btn" />
        </div>
        <div class="login-link">
            <p>Already have an account? <a href="Login.aspx">Sign In Here</a></p>
        </div>
    </div>
</asp:Content>




