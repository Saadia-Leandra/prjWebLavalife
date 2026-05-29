<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="accueil.aspx.cs" Inherits="prjWebLavalife.accueil" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bienvenue sur Lavalife</title>
    
  
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js" defer></script>
    <script src="js/accueil.js" defer></script>
    <style>
        body {
            margin: 0;
            padding: 0;
            min-height: 100vh;
            font-family: "Open Sans", Arial, sans-serif;
            background: linear-gradient(135deg, #d90000 0%, #ff4d4d 40%, #ffcccc 100%);
            padding: 20px;
        }

        .container-main {
            max-width: 1200px;
            margin: 0 auto;
        }

        .welcome-header {
            text-align: center;
            margin-bottom: 30px;
            padding: 20px;
            background: white;
            border-radius: 14px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        }

        h1.welcome-title {
            font-weight: 300;
            color: #d90000;
            font-size: 32px;
            margin-bottom: 10px;
        }

        .welcome-subtitle {
            font-size: 18px;
            color: #666;
            margin-bottom: 0;
        }

        .user-card {
            background: white;
            border-radius: 14px;
            padding: 25px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            height: 100%;
            text-align: center;
        }

        .features-card {
            background: white;
            border-radius: 14px;
            padding: 30px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            height: 100%;
        }

        .feature-card {
            transition: all 0.3s ease;
            border: 1px solid #e0e0e0;
            border-radius: 12px;
            height: 100%;
            background: #f8f9fa;
        }

        .feature-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.12) !important;
            background: white;
        }

        .feature-card.search-card {
            border-top: 4px solid #007bff;
        }

        .feature-card.message-card {
            border-top: 4px solid #28a745;
        }

        .feature-icon {
            font-size: 2.5rem;
            margin-bottom: 15px;
        }

        .search-icon {
            color: #007bff;
        }

        .message-icon {
            color: #28a745;
        }

        .user-avatar {
            width: 140px;
            height: 140px;
            object-fit: cover;
            border-radius: 50%;
            border: 4px solid #ff4d4d;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            margin-bottom: 20px;
        }

        .user-name {
            font-size: 1.5rem;
            font-weight: 600;
            color: #333;
            margin-bottom: 5px;
        }

        .user-username {
            color: #666;
            font-size: 1.1rem;
            margin-bottom: 20px;
        }

        .user-details {
            text-align: left;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #eee;
        }

        .detail-item {
            margin-bottom: 10px;
            font-size: 0.95rem;
        }

        .detail-label {
            font-weight: 600;
            color: #555;
        }

        .detail-value {
            color: #777;
        }

        .card-title-feature {
            font-size: 1.3rem;
            font-weight: 600;
            color: #333;
            margin-bottom: 10px;
        }

        .card-text-feature {
            color: #666;
            font-size: 0.95rem;
            line-height: 1.5;
        }

        .logout-btn {
            margin-top: 30px;
            width: 100%;
            padding: 12px;
            font-size: 1.1rem;
            border-radius: 8px;
        }

        .features-title {
            font-size: 1.8rem;
            font-weight: 300;
            color: #d90000;
            margin-bottom: 25px;
            text-align: center;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .fade-in {
            animation: fadeIn 0.6s ease-out;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container container-main fade-in">
            
           
            <div class="welcome-header">
                <h1 class="welcome-title">Bienvenue sur Lavalife</h1>
                <p class="welcome-subtitle">Nous sommes ravis de vous revoir</p>
               
            </div>
            
            <div class="row g-4">
              
                <div class="col-lg-4">
                    <div class="user-card fade-in" style="animation-delay: 0.1s">
                        <div class="user-info">
                            <asp:Image ID="imgAvatar" runat="server" 
                                     CssClass="user-avatar" 
                                     ImageUrl="~/images/avatars/avatar_femme1.jpg" />
                            
                            <div class="user-name">
                                <asp:Label ID="lblFirstName" runat="server" ></asp:Label>
                            </div>
                            
                           
                            
                            <div class="user-details">
                                <div class="detail-item">
                                    <span class="detail-label">Statut :</span>
                                    <span class="detail-value">Connecté</span>
                                </div>
                               
                            </div>
                            
                            <asp:Button ID="btnLogout" runat="server" 
                                     Text="Déconnexion" 
                                     CssClass="btn btn-outline-danger logout-btn" OnClick="btnLogout_Click"
                              
                                     />
                        </div>
                    </div>
                </div>
                
              
                <div class="col-lg-8">
                    <div class="features-card fade-in" style="animation-delay: 0.2s">
                        <h3 class="features-title">Que souhaitez-vous faire ?</h3>
                        
                        <div class="row g-4">
                           
                            <div class="col-md-6">
                                <asp:HyperLink ID="lnkRecherche" runat="server" 
                                             NavigateUrl="~/recherche.aspx" 
                                             CssClass="text-decoration-none">
                                    <div class="card feature-card search-card h-100">
                                        <div class="card-body d-flex flex-column align-items-center text-center p-4">
                                            <div class="feature-icon search-icon">
                                                <i class="bi bi-search-heart"></i>
                                            </div>
                                            <h4 class="card-title-feature">Recherche 🔍</h4>
                                            <p class="card-text-feature">
                                                Trouvez des personnes qui partagent vos passions, 
                                                vos centres d'intérêt. 
                                                Faites de nouvelles rencontres !
                                            </p>
                                            <div class="mt-auto pt-3">
                                                <span class="btn btn-primary">Explorer</span>
                                            </div>
                                        </div>
                                    </div>
                                </asp:HyperLink>
                            </div>
              
                            <div class="col-md-6">
                                <asp:HyperLink ID="lnkMessages" runat="server" 
                                             NavigateUrl="~/afficherMessages.aspx" 
                                             CssClass="text-decoration-none">
                                    <div class="card feature-card message-card h-100">
                                        <div class="card-body d-flex flex-column align-items-center text-center p-4">
                                            <div class="feature-icon message-icon">
                                                <i class="bi bi-chat-dots-fill"></i>
                                            </div>
                                            <h4 class="card-title-feature">Messages 💌</h4>
                                            <p class="card-text-feature">
                                                Consultez vos conversations, répondez aux messages 
                                                et restez en contact avec vos matches. 
                                                Ne manquez aucune opportunité de connexion !
                                            </p>
                                            <div class="mt-auto pt-3">
                                                <span class="btn btn-success">Voir mes messages</span>
                                            </div>
                                        </div>
                                    </div>
                                </asp:HyperLink>
                            </div>
                            
                         
                            
                        </div>
                       
                    </div>
                </div>
            </div>
        </div>
    </form>
    
  
    
    
   
</body>
</html>