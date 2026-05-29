<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="detailResultat.aspx.cs" Inherits="prjWebLavalife.detailResultat" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Profil - Lavalife</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #d90000 0%, #ff4d4d 40%, #ffcccc 100%);
            min-height: 100vh;
            padding: 20px;
        }
        .profile-card {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            max-width: 800px;
            margin: 0 auto;
        }
        .profile-img {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            object-fit: cover;
            border: 5px solid #ff4d4d;
            margin-bottom: 20px;
        }
        .info-item {
            margin-bottom: 10px;
            padding: 10px;
            border-bottom: 1px solid #eee;
        }
        .info-label {
            font-weight: bold;
            color: #d90000;
            min-width: 150px;
            display: inline-block;
        }
        .btn-back {
            background: #6c757d;
            color: white;
            border: none;
            padding: 10px 25px;
            border-radius: 5px;
            margin-top: 20px;
        }
        .btn-message {
            background: #d90000;
            color: white;
            border: none;
            padding: 10px 25px;
            border-radius: 5px;
            margin-top: 20px;
        }
        h2 {
            color: #d90000;
            text-align: center;
            margin-bottom: 30px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="profile-card">
                <h2>Profil du membre</h2>
                
                <asp:Label ID="lblMessage" runat="server" CssClass="text-danger" Font-Bold="true"></asp:Label>
                
                <div class="text-center">
                    <asp:Image ID="imgAvatar" runat="server" CssClass="profile-img" />
                    <h3><asp:Label ID="lblNomComplet" runat="server"></asp:Label></h3>
                </div>
                
                <div class="profile-info">
                    <div class="info-item">
                        <span class="info-label">Âge:</span>
                        <asp:Label ID="lblAge" runat="server"></asp:Label>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Genre:</span>
                        <asp:Label ID="lblGenre" runat="server"></asp:Label>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Est intéressé(e) par:</span>
                        <asp:Label ID="lblInteret" runat="server"></asp:Label>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Date de naissance:</span>
                        <asp:Label ID="lblNaissance" runat="server"></asp:Label>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Groupe ethnique:</span>
                        <asp:Label ID="lblEthnie" runat="server"></asp:Label>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Recherche:</span>
                        <asp:Label ID="lblRaison" runat="server"></asp:Label>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Email:</span>
                        <asp:Label ID="lblEmail" runat="server"></asp:Label>
                    </div>
                </div>
                
                <div class="text-center mt-4">
                    <asp:Button ID="btnRetour" runat="server" Text="Retour aux résultats" 
                        CssClass="btn-back me-3" OnClick="btnRetour_Click"  />
                    <asp:Button ID="btnMessage" runat="server" Text="Envoyer un message" 
                        CssClass="btn-message" OnClick="btnMessage_Click"  />
                </div>
            </div>
        </div>
    </form>
</body>
</html>
