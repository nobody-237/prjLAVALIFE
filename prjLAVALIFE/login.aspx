<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="prjLAVALIFE.login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Lavalife - Log In</title>
    <style type="text/css">
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            background-color: #f2f2f2;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: #333333;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /*barre superieure avec logo rouge*/
        .top-bar {
            padding: 18px 25px;
        }

        .top-bar img {
            width: 150px;
            cursor: pointer;
        }

        /*zone centrale*/
        .main-wrapper {
            flex: 1;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 10px 20px;
        }

        /*carte blanche principale*/
        .login-card {
            display: flex;
            width: 1060px;
            max-width: 100%;
            height: 540px;
            background-color: #ffffff;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
        }

        /*photo de gauche*/
        .card-image {
            width: 66%;
            height: 100%;
            background: url('images/login-couple.jpg') no-repeat center center;
            background-size: cover;
        }

        /*formulaire de droite*/
        .card-form {
            width: 34%;
            padding: 25px 30px;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .mini-logo {
            width: 38px;
            height: 38px;
            margin-bottom: 20px;
        }

        .form-group {
            width: 100%;
            margin-bottom: 18px;
            text-align: left;
        }

        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #222;
            margin-bottom: 6px;
        }

        .input-box {
            width: 100%;
            height: 40px;
            border: 1px solid #dcdcdc;
            border-radius: 5px;
            padding: 0 12px;
            font-size: 14px;
            outline: none;
            transition: border-color 0.2s;
        }

        .input-box:focus {
            border-color: #d91e18;
        }

        .btn-submit {
            width: 100%;
            height: 42px;
            background-color: #d91e18;
            color: #ffffff;
            border: none;
            border-radius: 22px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            margin-top: 10px;
            transition: background-color 0.2s;
        }

        .btn-submit:hover {
            background-color: #b81813;
        }

        .forgot-link {
            margin-top: 22px;
            font-size: 13px;
            color: #0000ee;
            text-decoration: none;
        }

        .forgot-link:hover {
            text-decoration: underline;
        }

        .divider {
            width: 100%;
            border: none;
            border-top: 1px solid #eeeeee;
            margin: 25px 0;
        }

        .signup-prompt {
            font-size: 13px;
            color: #333;
        }

        .signup-prompt a {
            color: #e60000;
            font-weight: 600;
            text-decoration: none;
            margin-left: 4px;
        }

        .signup-prompt a:hover {
            text-decoration: underline;
        }

        .error-label {
            color: #d91e18;
            font-size: 12px;
            margin-top: 10px;
            font-weight: 600;
            text-align: center;
        }

        /*pied de page legal*/
        .footer-legal {
            max-width: 960px;
            text-align: center;
            font-size: 11px;
            color: #222;
            line-height: 1.5;
            margin-top: 22px;
            margin-bottom: 20px;
        }

        .footer-legal a {
            color: #0000ee;
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- barre superieure avec l'option de  retour vers acceuil.aspx -->
        <div class="top-bar">
            <a href="acceuil.aspx">
                <img src="images/logo-rouge.png" alt="Lavalife" />
            </a>
        </div>

        <div class="main-wrapper">
            <!-- carte principale -->
            <div class="login-card">
                
                <!-- photo de gauche -->
                <div class="card-image"></div>

                <!-- formulaire de droite -->
                <div class="card-form">
                    <img src="images/logo-rond.png" alt="Lavalife" class="mini-logo" />

                    <div class="form-group">
                        <label>Email address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="input-box"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="input-box" TextMode="Password"></asp:TextBox>
                    </div>

                    <asp:Button ID="btnLogIn" runat="server" Text="Log In" CssClass="btn-submit" OnClick="btnLogIn_Click" />

                    <asp:Label ID="lblErreur" runat="server" CssClass="error-label"></asp:Label>

                    <a href="#" class="forgot-link">Forgot password?</a>

                    <hr class="divider" />

                    <div class="signup-prompt">
                        Don't have an account? <a href="#">Sign up</a>
                    </div>
                </div>

            </div>

            <!-- mentions legales -->
            <div class="footer-legal">
                All images design and other intellectual materials and copyrights &copy; 2026 Lavalife Ltd. All Rights Reserved. This is an adult service. By selecting any of the options above and/or creating your Lavalife profile, you are confirming that you are 18 years of age or older. Please be sure you have read and agree to our <a href="#">Privacy Policy</a> and <a href="#">Terms of Use.</a>
            </div>
        </div>
    </form>
</body>
</html>
