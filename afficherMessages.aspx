<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="afficherMessages.aspx.cs" Inherits="prjWebLavalife.afficherMessages" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Boîte de réception - Lavalife</title>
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
            width: 90%;
            max-width: 1200px;
        }
        .button {
            border: 2px solid;
            border-radius: 5px;
            border-color: #ffcccc;
            color: white;
            font-weight: bold;
            background-color: #d90000;
            width: 300px;
            height: 40px;
            cursor: pointer;
            font-size: 1rem;
            margin: 10px;
        }
        .button:hover {
            background-color: #ff4d4d;
        }
        body {
            background: linear-gradient(135deg, #d90000 0%, #ff4d4d 40%, #ffcccc 100%);
            min-height: 100vh;
            margin: 0;
            padding: 20px;
        }
        .message-label {
            font-size: 1.1rem;
            color: white;
            text-align: center;
            padding: 10px;
        }
        .table-header {
            background-color: #ffcccc;
            color: #d90000;
            font-weight: bold;
            text-align: center;
            padding: 15px;
            border: 1px solid #d90000;
        }
        .table-row {
            background-color: white;
            border: 1px solid #ffcccc;
        }
        .table-row-nouveau {
            background-color: #ffffcc;
            border: 2px solid #ffcc00;
            font-weight: bold;
        }
        .table-cell {
            padding: 12px;
            border: 1px solid #ffcccc;
            text-align: center;
        }
        .lien {
            color: #d90000;
            text-decoration: none;
            font-weight: bold;
            margin: 0 10px;
            padding: 5px 10px;
            border-radius: 3px;
        }
        .lien:hover {
            background-color: #ffcccc;
            text-decoration: underline;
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
            <h2>Boîte de réception</h2>
            <hr />
            
            <asp:Label ID="lblMessage" runat="server" CssClass="message-label" Font-Bold="true"></asp:Label>
            
            
            
            <asp:Table ID="tabMessages" GridLines="Both" runat="server" CssClass="messages-table">
            </asp:Table>
            
            <p>
                <asp:Button ID="btnComposer" OnClick="btnComposer_Click"  CssClass="button" runat="server" Text="Composer un nouveau message" />
                <asp:Button ID="btnAccueil" OnClick="btnAccueil_Click"  CssClass="button" runat="server" Text="Retour à l'accueil" />
            </p>
        </div>
    </form>
</body>
</html>
