<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="signup.aspx.cs" Inherits="prjWebLavalife.signup" %>

<!DOCTYPE html>
<html lang="en" ng-app="Lavalife">
<head runat="server">
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Sign Up – Lavalife</title>

    <link href="Css/finalbuild.css" rel="stylesheet" />
    <link href="Css/bootstrap-tour.min.css" rel="stylesheet" />
    <script src="js/angular.min.js"></script>
    <script src="js/directives.js"></script>
    <script src="js/angulartics.js"></script>
    <script src="js/angulartics-ga.js"></script>

    <style>
        label { color:#757575; font-size:13px; }
        h2 { margin-top:12px; text-align:left; line-height:25px; margin:10px 0; color:#ff0000; font-weight:300; padding-left:50px; }
        input, select { border-color:#e5e5e5!important; }
        .errors-holder { margin-bottom:20px; }
        .sign-up { margin-top:20px; width:100%; }
    </style>
</head>

<body ng-controller="SignupController as signup">
<form id="form1" runat="server">

<div id="wrap">

    <a href="index.html" id="logo-signup" class="visible-lg visible-md visible-sm"></a>

    <section class="container" style="min-width:300px!important;">
        <div class="row register-holder">

           
            <div class="col-md-8 hidden-sm hidden-xs" style="position:relative;height:100%;padding:0;">
                <div class="backgrounds">
                    <img class="selected" src="images/spring/ll_step1_img.jpg" />
                </div>
            </div>

           
            <div class="col-md-4 col-sm-12" id="register">

                <div class="lil-logo">
                    <img src="images/landing/ll_logo_registration_circle_sml.png" />
                </div>

                <div class="step-1">
                    <h2>Create Your Profile<br /><span>AND RECEIVE A 7-DAY FREE TRIAL.</span></h2>

                    <div class="step-content">


                        <div class="row">

                            <div class="form-group col-lg-6 col-md-6 col-sm-6 col-xs-6">
                                <label>First Name</label>
                                <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" />
                                <asp:RequiredFieldValidator ID="reqFirstname" runat="server"
                                    ControlToValidate="txtFirstName"
                                    ErrorMessage="First name required."
                                    CssClass="text-danger" />
                            </div>

                            <div class="form-group col-lg-6 col-md-6 col-sm-6 col-xs-6">
                                <label>Last Name</label>
                                <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" />
                                <asp:RequiredFieldValidator ID="reqLastname" runat="server"
                                    ControlToValidate="txtLastName"
                                    ErrorMessage="Last name required."
                                    CssClass="text-danger" />
                            </div>
                        </div>
                         <div class="form-group">
                             <label>Birthday</label>
                             <asp:TextBox ID="txtBirthday" runat="server"
                                 TextMode="Date"
                                 CssClass="form-control" />
                             <asp:RequiredFieldValidator ID="reqBirth" runat="server"
                                 ControlToValidate="txtBirthday"
                                 ErrorMessage="Birthdate required."
                                 CssClass="text-danger" />
                         </div>

                        <div class="form-group">
                            <label>I’m a</label>
                            <asp:DropDownList ID="cboGenderInterest" runat="server" CssClass="form-control"> </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="reqInterest" runat="server"
                                ControlToValidate="cboGenderInterest"
                                ErrorMessage="Selection required."
                                CssClass="text-danger" />
                        </div>

                        <div class="form-group">
                            <label>I’m looking for</label>
                            <asp:DropDownList ID="cboRaison" runat="server" CssClass="form-control"> </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="reqRaison" runat="server"
                                ControlToValidate="cboRaison"
                                ErrorMessage="Selection required."
                                CssClass="text-danger" />
                        </div>
                        <div class="form-group">
                            <label>Ethnic Group</label>
                            <asp:DropDownList ID="cboGroupEthnic" runat="server" CssClass="form-control"> </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="reqEthnic" runat="server"
                                ControlToValidate="cboGroupEthnic"
                                ErrorMessage="Selection required."
                                CssClass="text-danger" />
                        </div>

                       

                        <div class="form-group">
                            <label>Email Address</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" />
                            <asp:RequiredFieldValidator ID="reqEmail" runat="server"
                                ControlToValidate="txtEmail"
                                ErrorMessage="Email required."
                                CssClass="text-danger" />
                            <asp:RegularExpressionValidator ID="rgxEmail" runat="server"
                                ControlToValidate="txtEmail"
                                ValidationExpression="^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z0-9-.]{2,}$"
                                ErrorMessage="Invalid email format."
                                CssClass="text-danger" />
                        </div>

                        <div class="form-group">
                            <label>Password</label>
                            <asp:TextBox ID="txtPassword" runat="server"
                                CssClass="form-control"
                                TextMode="Password" />
                            <asp:RequiredFieldValidator ID="reqPass" runat="server"
                                ControlToValidate="txtPassword"
                                ErrorMessage="Password required."
                                CssClass="text-danger" />
                        </div>

                        <div class="form-group">
                            <label>Confirm Password</label>
                            <asp:TextBox ID="txtConfirm" runat="server"
                                CssClass="form-control"
                                TextMode="Password" />
                            <asp:CompareValidator ID="comPwd" runat="server"
                                ControlToValidate="txtConfirm"
                                ControlToCompare="txtPassword"
                                ErrorMessage="Passwords do not match."
                                CssClass="text-danger" />
                        </div>

                     <div>
                        <asp:Label ID="lblErreur" Font-Bold="true" ForeColor="Red" runat="server"></asp:Label>
                       
                    </div>

                        <asp:Button ID="btnSignup" runat="server"
                            Text="Join Now"
                            CssClass="sign-up" 
                            OnClick="btnSignup_Click"

                             />

                        <div class="sign-up-facebook" style="margin-bottom:50px;">
                            <p>or</p>
                            <asp:Button ID="btnFacebook" runat="server"
                                Text="Sign Up with Facebook"
                                CssClass="facebook" />
                        </div>

                        <div class="devider-line"></div>

                        <div class="sign-up-facebook">
                            <p>Already a member? <a href="login.aspx">Log in.</a></p>
                        </div>

                    </div>
                </div>

            </div>

        </div>
    </section>
</div>

</form>
</body>
</html>
