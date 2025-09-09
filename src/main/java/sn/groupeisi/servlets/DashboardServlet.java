package sn.groupeisi.servlets;


import sn.groupeisi.model.Utilisateur;
import sn.groupeisi.repository.DashboardRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private DashboardRepository dashboardRepository;

    @Override
    public void init() throws ServletException {
        dashboardRepository = new DashboardRepository();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Utilisateur user = (Utilisateur) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
            return;
        }

        String role = user.getRole();
        int userId = user.getId();

        switch (role) {
            case "ADMIN":
                loadAdminDashboard(request, response);
                break;
            case "PROPRIETAIRE":
                loadProprietaireDashboard(request, response, userId);
                break;
            case "LOCATAIRE":
                loadLocataireDashboard(request, response, userId);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
                return;
        }
    }

    private void loadAdminDashboard(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Statistiques générales
            long totalImmeubles = dashboardRepository.getTotalImmeubles();
            long totalUnites = dashboardRepository.getTotalUnites();
            long totalUtilisateurs = dashboardRepository.getTotalUtilisateurs();
            long totalLocataires = dashboardRepository.getTotalLocataires();
            long totalLocations = dashboardRepository.getTotalLocations();
            long totalPaiements = dashboardRepository.getTotalPaiements();
            long totalDemandes = dashboardRepository.getTotalDemandes();

            // Statistiques spécialisées
            long locationsActives = dashboardRepository.getLocationsActives();
            long locationsExpirees = dashboardRepository.getLocationsExpires();
            long demandesPendantes = dashboardRepository.getDemandesPendantes();
            long demandesAcceptees = dashboardRepository.getDemandesAcceptees();
            long demandesRejetees = dashboardRepository.getDemandesRejetees();

            Double revenuTotal = dashboardRepository.getRevenuTotalGeneral();

            // Attributs pour la vue
            request.setAttribute("immeubleCount", totalImmeubles);
            request.setAttribute("uniteCount", totalUnites);
            request.setAttribute("utilisateurCount", totalUtilisateurs);
            request.setAttribute("locataireCount", totalLocataires);
            request.setAttribute("locationCount", totalLocations);
            request.setAttribute("paiementCount", totalPaiements);
            request.setAttribute("demandeCount", totalDemandes);
            request.setAttribute("locationsActives", locationsActives);
            request.setAttribute("locationsExpirees", locationsExpirees);
            request.setAttribute("demandesPendantes", demandesPendantes);
            request.setAttribute("demandesAcceptees", demandesAcceptees);
            request.setAttribute("demandesRejetees", demandesRejetees);
            request.setAttribute("revenuTotal", revenuTotal);

            request.setAttribute("dashboardType", "admin");
            request.getRequestDispatcher("dashboard/acceuilAdmin.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            //request.setAttribute("error", "Erreur lors du chargement du tableau de bord: " + e.getMessage());
            //request.getRequestDispatcher("/views/error.jsp").forward(request, response);
        }
    }

    private void loadProprietaireDashboard(HttpServletRequest request, HttpServletResponse response, int proprietaireId)
            throws ServletException, IOException {

        try {
            // Statistiques du propriétaire
            long mesImmeubles = dashboardRepository.getImmeublesByProprietaire(proprietaireId);
            long mesUnites = dashboardRepository.getUnitesByProprietaire(proprietaireId);
            long mesLocations = dashboardRepository.getLocationsByProprietaire(proprietaireId);
            long mesPaiements = dashboardRepository.getPaiementsByProprietaire(proprietaireId);
            long mesDemandes = dashboardRepository.getDemandesByProprietaire(proprietaireId);

            Double monRevenu = dashboardRepository.getRevenuTotalProprietaire(proprietaireId);

            // Statistiques générales pour contexte
            long unitesDisponibles = dashboardRepository.getUnitesDisponibles();

            // Attributs pour la vue
            request.setAttribute("immeubleCount", mesImmeubles);
            request.setAttribute("uniteCount", mesUnites);
            request.setAttribute("locationCount", mesLocations);
            request.setAttribute("paiementCount", mesPaiements);
            request.setAttribute("demandeCount", mesDemandes);
            request.setAttribute("monRevenu", monRevenu);
            request.setAttribute("unitesDisponibles", unitesDisponibles);

            request.setAttribute("dashboardType", "proprietaire");
            request.getRequestDispatcher("dashboard/acceuilProprietaire.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            //request.setAttribute("error", "Erreur lors du chargement du tableau de bord: " + e.getMessage());
            //request.getRequestDispatcher("/views/error.jsp").forward(request, response);
        }
    }

    private void loadLocataireDashboard(HttpServletRequest request, HttpServletResponse response, int locataireId)
            throws ServletException, IOException {

        try {
            // Statistiques du locataire
            long mesLocations = dashboardRepository.getLocationsByLocataire(locataireId);
            long mesPaiements = dashboardRepository.getPaiementsByLocataire(locataireId);
            long mesDemandes = dashboardRepository.getDemandesByLocataire(locataireId);

            Double montantPaye = dashboardRepository.getMontantPayeParLocataire(locataireId);

            // Statistiques générales pour contexte
            long unitesDisponibles = dashboardRepository.getUnitesDisponibles();
            long totalImmeubles = dashboardRepository.getTotalImmeubles();

            // Attributs pour la vue
            request.setAttribute("locationCount", mesLocations);
            request.setAttribute("paiementCount", mesPaiements);
            request.setAttribute("demandeCount", mesDemandes);
            request.setAttribute("montantPaye", montantPaye);
            request.setAttribute("unitesDisponibles", unitesDisponibles);
            request.setAttribute("immeubleCount", totalImmeubles);

            request.setAttribute("dashboardType", "locataire");
            request.getRequestDispatcher("dashboard/acceuilLocataire.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            //request.setAttribute("error", "Erreur lors du chargement du tableau de bord: " + e.getMessage());
            //request.getRequestDispatcher("/views/error.jsp").forward(request, response);
        }
    }
}
