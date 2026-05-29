<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="resultatRecherche.aspx.cs" Inherits="prjWebLavalife.resultatRecherche" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Résultats - Lavalife</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #d90000 0%, #ff4d4d 40%, #ffcccc 100%);
            min-height: 100vh;
            padding: 20px;
        }
        .result-table {
            background: white;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        .profile-img {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid #ff4d4d;
        }
        .btn-message {
            background: #d90000;
            color: white;
            border: none;
            padding: 5px 15px;
            border-radius: 5px;
            font-size: 0.9rem;
        }
        .btn-message:hover {
            background: #ff4d4d;
        }
        h2 {
            color: white;
            text-align: center;
            margin-bottom: 30px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th {
            background-color: #f8f9fa;
            padding: 12px;
            text-align: left;
            border-bottom: 2px solid #dee2e6;
        }
        td {
            padding: 12px;
            border-bottom: 1px solid #dee2e6;
        }
        tr:hover {
            background-color: #f5f5f5;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2>Profils trouvés</h2>
            
            <asp:Label ID="lblMessage" runat="server" CssClass="text-white" Font-Bold="true"></asp:Label>
            
            <div class="result-table">
                <asp:Table ID="tabResultats" runat="server"></asp:Table>
            </div>
            
            <div class="text-center mt-4">
                <asp:Button ID="btnRetour" runat="server" Text="Retour à la recherche" 
                    CssClass="btn btn-light" OnClick="btnRetour_Click" />
            </div>
        </div>
    </form>
</body>
</html>
