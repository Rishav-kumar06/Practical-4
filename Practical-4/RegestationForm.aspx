<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="RegestationForm.aspx.cs"
    Inherits="Practical_4.RegestationForm" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <title>Online Event Registration</title>

    <style>
        body {
            font-family: Arial;
            background-color: #f2f2f2;
        }

        .container {
            width: 600px;
            margin: 30px auto;
            background-color: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 10px gray;
        }

        h2 {
            text-align: center;
        }

        .row {
            margin-bottom: 15px;
        }

        .label {
            display: inline-block;
            width: 150px;
            font-weight: bold;
            vertical-align: top;
        }

        .input {
            width: 300px;
            padding: 7px;
        }

        .button {
            padding: 8px 20px;
            margin-right: 10px;
        }

        .error {
            color: red;
            margin-left: 10px;
        }

        .success {
            display: block;
            margin-top: 20px;
            padding: 15px;
            background-color: #e8f5e9;
        }
    </style>

</head>

<body>

<form id="form1" runat="server">

    <div class="container">

        <h2>Online Event Registration</h2>

        <!-- Full Name -->
        <div class="row">

            <span class="label">Full Name:</span>

            <asp:TextBox
                ID="TextBox1"
                runat="server"
                CssClass="input"
                AutoPostBack="false"
                OnTextChanged="TextBox1_TextChanged">
            </asp:TextBox>

            <asp:RequiredFieldValidator
                ID="RequiredFieldValidator1"
                runat="server"
                ControlToValidate="TextBox1"
                ErrorMessage="Enter Full Name"
                CssClass="error"
                Display="Dynamic">
            </asp:RequiredFieldValidator>

        </div>


        <!-- Email -->
        <div class="row">

            <span class="label">Email:</span>

            <asp:TextBox
                ID="TextBox2"
                runat="server"
                CssClass="input">
            </asp:TextBox>

            <asp:RequiredFieldValidator
                ID="RequiredFieldValidator2"
                runat="server"
                ControlToValidate="TextBox2"
                ErrorMessage="Enter Email"
                CssClass="error"
                Display="Dynamic">
            </asp:RequiredFieldValidator>

            <asp:RegularExpressionValidator
                ID="RegularExpressionValidator1"
                runat="server"
                ControlToValidate="TextBox2"
                ErrorMessage="Enter valid email"
                CssClass="error"
                Display="Dynamic"
                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*">
            </asp:RegularExpressionValidator>

        </div>


        <!-- Contact -->
        <div class="row">

            <span class="label">Contact No:</span>

            <asp:TextBox
                ID="TextBox3"
                runat="server"
                CssClass="input">
            </asp:TextBox>

            <asp:RequiredFieldValidator
                ID="RequiredFieldValidator3"
                runat="server"
                ControlToValidate="TextBox3"
                ErrorMessage="Enter Contact No"
                CssClass="error"
                Display="Dynamic">
            </asp:RequiredFieldValidator>

        </div>


        <!-- College -->
        <div class="row">

            <span class="label">College:</span>

            <asp:TextBox
                ID="TextBox4"
                runat="server"
                CssClass="input">
            </asp:TextBox>

            <asp:RequiredFieldValidator
                ID="RequiredFieldValidator4"
                runat="server"
                ControlToValidate="TextBox4"
                ErrorMessage="Enter College"
                CssClass="error"
                Display="Dynamic">
            </asp:RequiredFieldValidator>

        </div>


        <!-- Department -->
        <div class="row">

            <span class="label">Department:</span>

            <asp:RadioButton
                ID="RadioButton1"
                runat="server"
                Text="Computer Engineering"
                GroupName="Department" />

            <br />

            <span class="label"></span>

            <asp:RadioButton
                ID="RadioButton2"
                runat="server"
                Text="IT"
                GroupName="Department" />

            <br />

            <span class="label"></span>

            <asp:RadioButton
                ID="RadioButton3"
                runat="server"
                Text="Electrical"
                GroupName="Department" />

            <br />

            <span class="label"></span>

            <asp:RadioButton
                ID="RadioButton4"
                runat="server"
                Text="Mechanical"
                GroupName="Department" />

        </div>


        <!-- Event -->
        <div class="row">

            <span class="label">Event:</span>

            <asp:DropDownList
                ID="DropDownList1"
                runat="server"
                CssClass="input">

                <asp:ListItem Text="Select Event" Value="0"></asp:ListItem>
                <asp:ListItem Text="Technical Fest" Value="1"></asp:ListItem>
                <asp:ListItem Text="Hackathon" Value="2"></asp:ListItem>
                <asp:ListItem Text="Workshop" Value="3"></asp:ListItem>
                <asp:ListItem Text="Seminar" Value="4"></asp:ListItem>

            </asp:DropDownList>

        </div>


        <!-- Gender -->
        <div class="row">

            <span class="label">Gender:</span>

            <asp:RadioButton
                ID="RadioButton5"
                runat="server"
                Text="Male"
                GroupName="Gender" />

            &nbsp;&nbsp;

            <asp:RadioButton
                ID="RadioButton6"
                runat="server"
                Text="Female"
                GroupName="Gender" />

        </div>


        <!-- Skills -->
        <div class="row">

            <span class="label">Skills:</span>

            <asp:CheckBox
                ID="CheckBox1"
                runat="server"
                Text="C" />

            &nbsp;&nbsp;

            <asp:CheckBox
                ID="CheckBox2"
                runat="server"
                Text="C++" />

            &nbsp;&nbsp;

            <asp:CheckBox
                ID="CheckBox3"
                runat="server"
                Text="Java" />

        </div>


        <!-- Address -->
        <div class="row">

            <span class="label">Address:</span>

            <asp:TextBox
                ID="TextBox5"
                runat="server"
                CssClass="input"
                TextMode="MultiLine"
                Rows="4">
            </asp:TextBox>

            <asp:RequiredFieldValidator
                ID="RequiredFieldValidator5"
                runat="server"
                ControlToValidate="TextBox5"
                ErrorMessage="Enter Address"
                CssClass="error"
                Display="Dynamic">
            </asp:RequiredFieldValidator>

        </div>


        <!-- Terms -->
        <div class="row">

            <span class="label"></span>

            <asp:CheckBox
                ID="CheckBox4"
                runat="server"
                Text="I accept Terms and Conditions" />

        </div>


        <!-- Buttons -->
        <div class="row">

            <span class="label"></span>

            <asp:Button
                ID="Button1"
                runat="server"
                Text="Register"
                CssClass="button"
                OnClick="Button1_Click" />

            <asp:Button
                ID="Button2"
                runat="server"
                Text="Reset"
                CssClass="button"
                CausesValidation="false"
                OnClick="Button2_Click" />

        </div>


        <!-- Link Button -->
        <div class="row">

            <span class="label"></span>

            <asp:LinkButton
                ID="LinkButton1"
                runat="server"
                OnClick="LinkButton1_Click">
                Already Registered?
            </asp:LinkButton>

        </div>


        <!-- Output -->
        <asp:Label
            ID="Label11"
            runat="server"
            CssClass="success">
        </asp:Label>

    </div>

</form>

</body>
</html>