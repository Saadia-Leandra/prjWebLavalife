<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="lireMessage.aspx.cs" Inherits="prjWebLavalife.lireMessage" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Lire un message - Lavalife</title>
    <style type="text/css">
        h1, h2 {
            color: #d90000;
            text-align: center;
            background-color: #ffcccc;
            padding: 10px;
            border-radius: 5px;
        }
        table {
            margin: auto;
            font-weight: bold;
            background-color: white;
            border-radius: 10px;
            padding: 20px;
            border-spacing: 10px;
            border: 2px solid;
            border-color: #d90000;
            width: 700px;
        }
        .button {
            border: 2px solid;
            border-radius: 5px;
            border-color: #ffcccc;
            color: white;
            font-weight: bold;
            background-color: #d90000;
            width: 250px;
            height: 40px;
            cursor: pointer;
            font-size: 1rem;
        }
        .button:hover {
            background-color: #ff4d4d;
        }
        .label-title {
            color: #d90000;
            font-size: 1.1rem;
            vertical-align: top;
            padding: 8px;
            width: 150px;
        }
        .label-content {
            color: #333;
            font-weight: bold;
            background-color: white;
            padding: 10px;
            border: 1px solid #ffcccc;
            border-radius: 5px;
            display: block;
            min-height: 30px;
        }
        .message-content {
            color: #333;
            font-weight: bold;
            background-color: white;
            padding: 15px;
            border: 1px solid #ffcccc;
            border-radius: 5px;
            display: block;
            min-height: 200px;
            line-height: 1.5;
            white-space: pre-wrap;
            word-wrap: break-word;
        }
        td {
            vertical-align: top;
            padding: 12px;
        }
        body {
            background: linear-gradient(135deg, #d90000 0%, #ff4d4d 40%, #ffcccc 100%);
            min-height: 100vh;
            margin: 0;
            padding: 20px;
        }
        p {
            text-align: center;
            margin-top: 30px;
        }
        hr {
            border: 1px solid #d90000;
            width: 80%;
            margin: 20px auto;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>LAVALIFE - RENCONTRES</h1>
            <h2>Lecture du message</h2>
            <hr />
            
            <asp:Label ID="lblMessage" runat="server" Font-Bold="true" ForeColor="Red" Visible="false"></asp:Label>
            
            <table>
                <tr>
                    <td class="label-title">Expéditeur :</td>
                    <td>
                        <asp:Label ID="lblExpediteur" CssClass="label-content" runat="server"></asp:Label>
                    </td>
                </tr>
              
                <tr>
                    <td class="label-title">Titre :</td>
                    <td>
                        <asp:Label ID="lblTitre" CssClass="label-content" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="label-title">Date et heure :</td>
                    <td>
                        <asp:Label ID="lblDate" CssClass="label-content" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="label-title">Message :</td>
                    <td>
                        <asp:Label ID="lblContenu" CssClass="message-content" runat="server"></asp:Label>
                    </td>
                </tr>
            </table>
            
            <p>
                <asp:Button ID="btnRepondre"  runat="server" OnClick="btnRepondre_Click" Text="Répondre" CssClass="button" />
                <asp:Button ID="btnRetour"  runat="server" OnClick="btnRetour_Click" Text="Retour à la boîte de réception" CssClass="button" />
            </p>
        </div>
    </form>
</body>
</html>
