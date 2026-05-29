<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="composerMessage.aspx.cs" Inherits="prjWebLavalife.composerMessage" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Envoyer un message - Lavalife</title>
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
            width: 500px;
        }
        .button {
            border: 2px solid;
            border-radius: 5px;
            border-color: #ffcccc;
            color: white;
            font-weight: bold;
            background-color: #d90000;
            width: 120px;
            height: 35px;
            cursor: pointer;
        }
        .button:hover {
            background-color: #ff4d4d;
        }
        .boite {
            border: 2px solid;
            border-radius: 5px;
            border-color: #ffcccc;
            color: #333;
            font-weight: bold;
            background-color: white;
            width: 350px;
            height: 25px;
        }
        .boite-message {
            border: 2px solid;
            border-radius: 5px;
            border-color: #ffcccc;
            color: #333;
            font-weight: bold;
            background-color: white;
            width: 350px;
            height: 200px;
        }
        td {
            vertical-align: top;
            padding: 8px;
        }
        body {
            background: linear-gradient(135deg, #d90000 0%, #ff4d4d 40%, #ffcccc 100%);
            min-height: 100vh;
            margin: 0;
            padding: 20px;
        }
        .message-label {
            font-size: 1.1rem;
            color: #d90000;
        }
         .validation-summary {
            color: #d90000;
            font-weight: bold;
            text-align: center;
            margin: 10px 0;
            padding: 10px;
            background-color: #ffcccc;
            border-radius: 5px;
            border: 1px solid #d90000;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>LAVALIFE - RENCONTRES</h1>
            <h2>Ecrire un nouveau message</h2>
            <hr />
            
            <asp:Label ID="lblMessage" runat="server" Font-Bold="true" ForeColor="white"></asp:Label>
            
            <table>
                <tr>
                    <td class="message-label">Destinataire :</td>
                    <td>
                        <asp:DropDownList ID="cboDestinataires" CssClass="boite" runat="server" AutoPostBack="true" ></asp:DropDownList>
                         <asp:RequiredFieldValidator ID="rfvDestinataires" runat="server" 
                            ControlToValidate="cboDestinataires"
                            InitialValue="0"
                            ErrorMessage="Veuillez sélectionner un destinataire"
                            Display="Dynamic"
                           
                            ValidationGroup="msg">
                            *
                        </asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="message-label">Titre :</td>
                    <td>
                        <asp:TextBox ID="txtTitre" CssClass="boite" runat="server" MaxLength="100"></asp:TextBox>
                         <asp:RequiredFieldValidator ID="rfvTitre" runat="server" 
                            ControlToValidate="txtTitre"
                            ErrorMessage="Veuillez entrer un titre">
                           
                        </asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="message-label">Message :</td>
                    <td>
                        <asp:TextBox ID="txtMessage" CssClass="boite-message" TextMode="MultiLine" runat="server" MaxLength="1500"></asp:TextBox>
                         <asp:RequiredFieldValidator ID="rfvMessage" runat="server" 
                            ControlToValidate="txtMessage"
                            ErrorMessage="Veuillez entrer un message"
                          >
                            
                        </asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Button ID="btnEnvoyer" OnClick="btnEnvoyer_Click"  runat="server" Text="Envoyer" CssClass="button" />
                    </td>
                    <td>
                        <asp:Button ID="btnAnnuler" OnClick="btnAnnuler_Click"  runat="server" Text="Annuler" CssClass="button" />
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>