package sn.groupeisi.servlets;


import sn.groupeisi.model.DemandeLocation;
import sn.groupeisi.model.UniteDeLocation;
import sn.groupeisi.model.Utilisateur;
import sn.groupeisi.repository.DemandeLocationRepository;
import sn.groupeisi.repository.UniteDeLocationRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Date;
import java.util.List;

@WebServlet("/demande")
public class DemandeLocationServlet extends HttpServlet {

    private DemandeLocationRepository demandeRepo = new DemandeLocationRepository();
    private UniteDeLocationRepository uniteRepo = new UniteDeLocationRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = (req.getParameter("action") == null) ? "list" : req.getParameter("action");
        Utilisateur user = (Utilisateur) req.getSession().getAttribute("user");

        try {
            switch (action) {
                case "list":
                    List<DemandeLocation> demandes;
                    if (user != null && "ADMIN".equals(user.getRole())) {
                        demandes = demandeRepo.getAll();
                    } else if (user != null && "PROPRIETAIRE".equals(user.getRole())) {
                        demandes = demandeRepo.getByProprietaireId(user.getId());
                    } else if (user != null && "LOCATAIRE".equals(user.getRole())) {
                        demandes = demandeRepo.getByLocataireId(user.getId());
                    } else {
                        demandes = List.of();
                        req.setAttribute("error", "Accès refusé !");
                    }
                    req.setAttribute("demandes", demandes);
                    req.getRequestDispatcher("demande/demande.jsp").forward(req, resp);
                    break;

                case "add":
                    // Page pour envoyer une demande (choix de l’unité)
                    List<UniteDeLocation> unites = uniteRepo.getDisponibles();
                    req.setAttribute("unites", unites);
                    req.getRequestDispatcher("demande/addDemande.jsp").forward(req, resp);
                    break;
                case "createDirect": // locataire crée une demande directement
                    if (user != null && "LOCATAIRE".equals(user.getRole())) {
                        int uniteId = Integer.parseInt(req.getParameter("uniteId"));
                        UniteDeLocation unite = uniteRepo.getById(uniteId);

                        DemandeLocation demande = new DemandeLocation();
                        demande.setLocataire(user);
                        demande.setUnite(unite);
                        demande.setDateDemande(new Date());
                        demande.setStatut("EN ATTENTE");

                        demandeRepo.add(demande);
                        resp.sendRedirect("demande?action=list&success=Demande envoyée !");
                    } else {
                        resp.sendRedirect("unite?action=list&error=Action non autorisée !");
                    }
                    break;
                case "valider":
                    int idValider = Integer.parseInt(req.getParameter("id"));
                    demandeRepo.updateStatut(idValider, "VALIDÉE");
                    resp.sendRedirect("demande?action=list");
                    break;

                case "refuser":
                    int idRefuser = Integer.parseInt(req.getParameter("id"));
                    demandeRepo.updateStatut(idRefuser, "REFUSÉE");
                    resp.sendRedirect("demande?action=list");
                    break;

                case "delete":
                    int idDelete = Integer.parseInt(req.getParameter("id"));
                    demandeRepo.delete(idDelete);
                    resp.sendRedirect("demande?action=list");
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Erreur: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        Utilisateur user = (Utilisateur) req.getSession().getAttribute("user");

        try {
            if ("save".equals(action) && user != null && "LOCATAIRE".equals(user.getRole())) {
                int uniteId = Integer.parseInt(req.getParameter("uniteId"));
                UniteDeLocation unite = uniteRepo.getById(uniteId);

                DemandeLocation demande = new DemandeLocation();
                demande.setLocataire(user);
                demande.setUnite(unite);
                demande.setDateDemande(new Date());
                demande.setStatut("EN ATTENTE");

                demandeRepo.add(demande);
                resp.sendRedirect("demande?action=list&success=Demande envoyée avec succès !");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("demande?action=list&error=" + e.getMessage());
        }
    }
}

