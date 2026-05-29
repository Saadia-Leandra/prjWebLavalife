<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="recherche.aspx.cs" Inherits="prjWebLavalife.recherche" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recherche - Lavalife</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
     <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js" defer></script>
  <script src="js/recherche.js" defer></script>
    
    <style>
        body {
            font-family: "Open Sans", Arial, sans-serif;
            background: linear-gradient(135deg, #d90000 0%, #ff4d4d 40%, #ffcccc 100%);
            min-height: 100vh;
            padding: 20px;
        }
        
        .search-container {
            max-width: 800px;
            margin: 0 auto;
        }
        
        .search-card {
            background: white;
            border-radius: 14px;
            padding: 30px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.15);
        }
        
        h2 {
            color: #d90000;
            font-weight: 300;
            margin-bottom: 25px;
            text-align: center;
        }
        
        .form-label {
            font-weight: 600;
            color: #555;
            margin-bottom: 8px;
            display: block;
        }
        
        .btn-search {
            background: linear-gradient(135deg, #d90000 0%, #ff4d4d 100%);
            border: none;
            color: white;
            padding: 12px 30px;
            font-size: 1.1rem;
            border-radius: 8px;
            transition: all 0.3s;
            width: 100%;
            margin-top: 10px;
        }
        
        .btn-search:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(217, 0, 0, 0.3);
        }
        
        .btn-back {
            background: #6c757d;
            border: none;
            color: white;
            padding: 12px 30px;
            font-size: 1.1rem;
            border-radius: 8px;
            width: 100%;
            margin-top: 10px;
        }
        
        .info-note {
            background: #f8f9fa;
            border-left: 4px solid #007bff;
            padding: 12px;
            margin-bottom: 20px;
            border-radius: 4px;
            font-size: 0.9rem;
        }
        
        .criteria-box {
            background: #f8f9fa;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 15px;
            border: 1px solid #e0e0e0;
        }
        
        .criteria-label {
            font-weight: 600;
            color: #d90000;
            font-size: 0.9rem;
            margin-bottom: 5px;
        }
        
        .criteria-value {
            color: #333;
            font-size: 1rem;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container search-container">
            
            <div class="text-center mb-4">
                <h1 class="text-white">Trouvez votre match</h1>
                <p class="text-white">Personnalisez vos critères de recherche</p>
            </div>
            
            <div class="search-card">
                <h2>Critères de recherche</h2>
                
               
                
                <div class="row mb-4">
                    <div class="col-md-12">
                        <div class="criteria-box">
                            <div class="criteria-label">Vos préférences par défaut :</div>
                            <div class="row">
                                <div class="col-md-3">
                                    <div class="criteria-label">Genre recherché :</div>
                                    <div class="criteria-value">
                                        <asp:Label ID="lblGenreRecherche" runat="server" Text="Non défini"></asp:Label>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="criteria-label">Groupe ethnique :</div>
                                    <div class="criteria-value">
                                        <asp:Label ID="lblEthnie" runat="server" Text="Non défini"></asp:Label>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="criteria-label">Type de relation :</div>
                                    <div class="criteria-value">
                                        <asp:Label ID="lblRaison" runat="server" Text="Non défini"></asp:Label>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="criteria-label">Votre genre :</div>
                                    <div class="criteria-value">
                                        <asp:Label ID="lblMonGenre" runat="server" Text="Non défini"></asp:Label>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="row g-4">
                    
                    <div class="col-md-6">
                        <label class="form-label">Genre recherché</label>
                        <asp:DropDownList ID="cboGenderInterest" runat="server" CssClass="form-select form-select-lg">
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="reqGenre" runat="server" ControlToValidate="cboGenderInterest" ErrorMessage="Préciser le genre recherché"></asp:RequiredFieldValidator>
                    </div>
                     
                    <div class="col-md-6">
                        <label class="form-label">Groupe ethnique</label>
                        <asp:DropDownList ID="cboGroupEthnic" runat="server" CssClass="form-select form-select-lg">
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="reqEthnie" runat="server" ControlToValidate="cboGroupEthnic" ErrorMessage="Préciser le groupe ethnique"></asp:RequiredFieldValidator>
                    </div>
                    
                    <div class="col-md-6">
                        <label class="form-label">Type de relation</label>
                        <asp:DropDownList ID="cboRaison" runat="server" CssClass="form-select form-select-lg">
                        </asp:DropDownList>
                         <asp:RequiredFieldValidator ID="reqRaison" runat="server" ControlToValidate="cboRaison" ErrorMessage="Préciser votre interet"></asp:RequiredFieldValidator>
                    </div>
                    
                    <div class="col-md-6">
                        <label class="form-label">Tranche d'âge</label>
                        <div class="row g-2">
                            <div class="col">
                                <asp:TextBox ID="txtAgeMin" runat="server" 
                                    CssClass="form-control form-control-lg" 
                                    placeholder="Min"
                                    TextMode="Number"
                                    min="18"
                                    max="100"></asp:TextBox>
                            </div>
                            <div class="col-auto align-self-center">
                                <span class="text-muted">à</span>
                            </div>
                            <div class="col">
                                <asp:TextBox ID="txtAgeMax" runat="server" 
                                    CssClass="form-control form-control-lg" 
                                    placeholder="Max"
                                    TextMode="Number"
                                    min="18"
                                    max="100"></asp:TextBox>
                            </div>
                        </div>
                        <small class="text-muted"> âge entre 18 et 100</small>
                    </div>
                    
                </div>
                
                <div class="row mt-5">
                    <div class="col-md-6">
                        <asp:Button ID="btnRechercher" runat="server" 
                            Text="Rechercher" 
                            CssClass="btn-search" OnClick="btnRechercher_Click"
                            />
                    </div>
                    <div class="col-md-6">
                        <asp:Button ID="btnAccueil" runat="server" 
                            Text="Retour à l'accueil" 
                            CssClass="btn-back" OnClick="btnAccueil_Click"
                           />
                    </div>
                </div>
                
                <div class="mt-3">
                    <asp:Label ID="lblMessage" runat="server" 
                        CssClass="text-danger" 
                        Font-Bold="true"
                        Visible="false"></asp:Label>
                </div>
            </div>
            
        </div>
    </form>
    
   
   
</body>
</html>