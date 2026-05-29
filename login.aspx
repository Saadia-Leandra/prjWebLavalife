<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="prjWebLavalife.login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Login - Lavalife</title>

<link href="Css/finalbuild.css" rel="stylesheet" />
<link href="Css/bootstrap-tour.min.css" rel="stylesheet" />
    <script src="js/angular.min.js"></script>
    <script src="js/directives.js"></script>
	<script src="js/angulartics.js"></script>
	<script src="js/angulartics-ga.js"></script>
</head>
  
   
<body>
    <form id="form1" runat="server">
      <div id="wrap">

            <a href="index.aspx" id="logo-signup" class="visible-lg visible-md visible-sm"></a>

            <section class="container" style="min-width:300px !important;">

                <div class="row login-holder">

                    <div class="col-lg-8 col-md-8 col-sm-8 hidden-xs login-left"></div>

                    <div class="col-lg-4 col-md-4 col-sm-12" id="login">

                        <div class="lil-logo">
                            <img src="images/landing/ll_logo_registration_circle_sml.png" />
                        </div>

                        <h2>Log in<br /><span>Welcome back to Lavalife!</span></h2>

                        <div class="step-content">

                        

                            <div class="form-group">
                                <label>Email Address</label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" />
                                <asp:RequiredFieldValidator ID="reqEmail" runat="server"
                                    ControlToValidate="txtEmail"
                                    ErrorMessage="Email required."
                                    CssClass="text-danger" />
                                <asp:RegularExpressionValidator ID="rgxEmail" runat="server" ControlToValidate="txtEmail" Text="*" ForeColor="Red" ValidationExpression="^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z0-9-.]{2,}$" ErrorMessage="Format email incorrect !"></asp:RegularExpressionValidator>
                            </div>

                            <div class="form-group">
                                <label>Password 
               
                                </label>

                                <asp:TextBox ID="txtPassword" runat="server"
                                    TextMode="Password"
                                    CssClass="form-control" />

                                <asp:RequiredFieldValidator ID="reqPasswd" runat="server"
                                    ControlToValidate="txtPassword"
                                    ErrorMessage="Password required."
                                    CssClass="text-danger" />
                            </div>
                             <div>
                                 <asp:Label ID="lblErreur" Font-Bold="true" ForeColor="Red" runat="server"></asp:Label>
                                 
                             </div>

                            <span style="float:right;">
                                <a href="#">Forgot Password ?</a>
                             </span>

                            <asp:Button ID="btnLogin" runat="server"
                                Text="Login"
                                CssClass="sign-up"
                                Style="margin-top:80px;" OnClick="btnLogin_Click"
                                />

                           
                        </div>

                        <div class="sign-up-facebook" style="margin-bottom:80px;">
                            <p>or</p>
                            <asp:Button ID="btnFacebook" runat="server"
                                Text="Log In with Facebook"
                                CssClass="facebook" />
                        </div>

                        <div class="devider-line"></div>

                        <div style="text-align:center;margin-top:25px;margin-bottom:25px;color:#757575;">
                            Not a member yet?
                            <strong><a href="signup.aspx">Sign Up.</a></strong>
                        </div>

                    </div>

                </div>

            </section>
        </div>

        <div id="footer" class="hidden-sm hidden-xs">
            <footer class="container" style="min-width:300px !important;">
                <div class="col-md-1"></div>
                <div class="col-md-2">
                    <img style="margin-top:40px;" src="images/landing/ll_logodotcom_footer.png" />
                </div>
                <div class="col-md-8">
                    <p class="terms">
                        All images, design and copyrights © 2015 Lavalife Ltd.
                        Please read our 
                        <a href="privacy-policy.aspx" target="_blank">Privacy Policy</a> 
                        and 
                        <a href="terms-of-use.aspx" target="_blank">Terms of Use</a>.
                    </p>
                </div>
                <div class="col-md-1"></div>
            </footer>
        </div>
    </form>
</body>
</html>
