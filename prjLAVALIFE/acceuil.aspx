<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="acceuil.aspx.cs" Inherits="prjLAVALIFE.acceuil" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Lavalife - Where singles click</title>
    <style type="text/css">
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body, html {
            height: 100%;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            overflow: hidden;
        }

        /*plein ecran*/
        .split-screen {
            display: flex;
            width: 100%;
            height: 100vh;
            position: relative;
        }

        /*section de gauche (40%)*/
        .left-pane {
            width: 40%;
            height: 100%;
            background: linear-gradient(rgba(15, 25, 38, 0.72), rgba(15, 25, 38, 0.55)), url('images/bg-gauche.jpg') no-repeat center center;
            background-size: cover;
            border-right: 4px solid #ffffff;
            padding: 35px 45px;
            color: #ffffff;
            display: flex;
            flex-direction: column;
        }

        .logo-top-left {
            width: 185px;
            margin-bottom: 50px;
        }

        .left-pane h2 {
            font-size: 36px;
            font-weight: 400;
            line-height: 1.15;
            letter-spacing: 0.5px;
            margin-bottom: 15px;
        }

        .call-text {
            font-size: 18px;
            margin-bottom: 18px;
        }

        .call-text span {
            color: #e60000;
            text-decoration: underline;
            font-weight: 500;
        }

        .sub-text {
            font-size: 13px;
            line-height: 1.6;
            letter-spacing: 0.5px;
            margin-bottom: 25px;
            text-transform: uppercase;
        }

        /*section de droite (60%)*/
        .right-pane {
            width: 60%;
            height: 100%;
            background: linear-gradient(rgba(78, 88, 98, 0.72), rgba(78, 88, 98, 0.42)), url('images/bg-droite.jpg') no-repeat center center;
            background-size: cover;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: #ffffff;
            padding: 0 80px;
        }

        .slogan-box {
            margin-top: -120px;
        }

        .slogan-title {
            font-size: 28px;
            font-weight: 400;
            letter-spacing: 1px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.7);
            padding-bottom: 10px;
            margin-bottom: 20px;
            display: inline-block;
        }

        .slogan-title strong {
            font-size: 46px;
            font-weight: 700;
            letter-spacing: 2px;
        }

        .slogan-desc {
            font-size: 15px;
            line-height: 1.6;
            max-width: 560px;
            margin: 0 auto 35px auto;
            color: #f2f2f2;
        }

        /*badge central chevauchant la ligne blanche*/
        .center-badge {
            position: absolute;
            left: 40%;
            top: 52%;
            transform: translate(-50%, -50%);
            width: 125px;
            height: 125px;
            background-color: #e60000;
            border: 4px solid #ffffff;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 10;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.25);
        }

        .center-badge img {
            width: 85px;
        }

        /*boutons rouges et blancs*/
        .btn-group {
            display: flex;
            gap: 25px;
            justify-content: center;
        }

        .btn-red {
            background-color: #e60000;
            color: #ffffff;
            border: 2px solid #e60000;
            border-radius: 25px;
            padding: 10px 42px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.2s;
        }

        .btn-red:hover {
            background-color: #cc0000;
            border-color: #cc0000;
        }

        .btn-white {
            background-color: #ffffff;
            color: #e60000;
            border: 2px solid #e60000;
            border-radius: 25px;
            padding: 10px 42px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.2s;
        }

        .btn-white:hover {
            background-color: #f8f8f8;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="split-screen">
            
            <!-- logo central -->
            <div class="center-badge">
                <img src="images/logo-rond.png" alt="Lavalife" />
            </div>

            <!-- colonne de gauche -->
            <div class="left-pane">
                <img src="images/logo-blanc.png" alt="Lavalife Logo" class="logo-top-left" />
                
                <h2>MEET FUN<br />SINGLES!</h2>
                
                <p class="call-text">Call <span>1-866-546-5282</span></p>
                
                <p class="sub-text">
                    CALL &bull; CLICK &bull; CONNECT<br />
                    TRY IT FREE!
                </p>

                <div>
                    <asp:Button ID="btnStartNow" runat="server" Text="Start now" CssClass="btn-red" OnClick="btnStartNow_Click" />
                </div>
            </div>

            <!-- colonne de droite -->
            <div class="right-pane">
                <div class="slogan-box">
                    <div class="slogan-title">
                        MAKE <strong>DATING FUN</strong> AGAIN!
                    </div>

                    <p class="slogan-desc">
                        Lavalife wants to put the excitement back in dating. We match your interests to help you break the ice and give you online dating tips along the way to make sure you have the best experience possible. Get started today.
                    </p>

                    <div class="btn-group">
                        <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn-red" OnClick="btnLogin_Click" />
                        <asp:Button ID="btnSignUp" runat="server" Text="Sign up" CssClass="btn-white" OnClick="btnSignUp_Click" />
                    </div>
                </div>
            </div>

        </div>
    </form>
</body>
</html>
