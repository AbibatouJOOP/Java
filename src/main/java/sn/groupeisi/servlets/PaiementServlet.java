package sn.groupeisi.servlets;

import sn.groupeisi.model.Location;
import sn.groupeisi.model.Paiement;
import sn.groupeisi.model.Utilisateur;
import sn.groupeisi.repository.LocationRepository;
import sn.groupeisi.repository.PaiementRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.text.SimpleDateFormat;
import java.io.IOException;
import java.util.Date;
import java.util.List;
import sn.groupeisi.service.RapportService;


@WebServlet("/paiement")
public class PaiementServlet extends HttpServlet {

    PaiementRepository paiementRepository = new PaiementRepository();
    LocationRepository locationRepository = new LocationRepository(); // pour récupérer les locations

    private SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = (req.getParameter("action") == null) ? "list" : req.getParameter("action");
        Utilisateur user = (Utilisateur) req.getSession().getAttribute("user");
        try {
            switch (action) {
                case "list":
                    List<Paiement> paiements ;
                    if (user != null && "ADMIN".equals(user.getRole())) {
                        paiements = paiementRepository.getAll();
                    } else if (user != null && "PROPRIETAIRE".equals(user.getRole())) {
                        paiements = paiementRepository.getByProprietaireId(user.getId());
                    } else if (user != null && "LOCATAIRE".equals(user.getRole())) {
                        paiements = paiementRepository.getByLocataireId(user.getId());
                    } else {
                        paiements = List.of();
                    }
                    req.setAttribute("paiements", paiements);
                    req.getRequestDispatcher("paiement/paiement.jsp").forward(req, resp);
                    break;


                case "add":
                    // récupérer toutes les locations avec locataire
                    List<Location> locationsAdd = locationRepository.getAll();
                    req.setAttribute("locations", locationsAdd);
                    req.getRequestDispatcher("paiement/addPaiement.jsp").forward(req, resp);
                    break;

                case "edit":
                    int idEdit = Integer.parseInt(req.getParameter("id"));
                    Paiement paiement = paiementRepository.getById(idEdit);
                    req.setAttribute("paiement", paiement);
                    List<Location> locationsEdit = locationRepository.getAll();
                    req.setAttribute("locations", locationsEdit);
                    req.getRequestDispatcher("paiement/addPaiement.jsp").forward(req, resp);
                    break;

                case "delete":
                    int idDelete = Integer.parseInt(req.getParameter("id"));
                    paiementRepository.delete(idDelete);
                    resp.sendRedirect("paiement?action=list");
                    break;
                case "recu":
                    int idRecu = Integer.parseInt(req.getParameter("id"));
                    Paiement paiementRecu = paiementRepository.getById(idRecu);

                    try {
                        byte[] pdf = RapportService.genererRecuPaiement(paiementRecu);

                        resp.setContentType("application/pdf");
                        resp.setHeader("Content-Disposition", "attachment; filename=recu_paiement_" + idRecu + ".pdf");
                        resp.getOutputStream().write(pdf);
                    } catch (Exception e) {
                        e.printStackTrace();
                        resp.sendRedirect("paiement?action=list&error=Erreur lors de la génération du reçu.");
                    }
                    break;

                case "rapportGlobal":
                    try {
                        List<Paiement> paiementsGlobal = paiementRepository.getAll();
                        byte[] pdfGlobal = RapportService.genererRapportPaiements(paiementsGlobal);


                        resp.setContentType("application/pdf");
                        resp.setHeader("Content-Disposition", "attachment; filename=rapport_global.pdf");
                        resp.getOutputStream().write(pdfGlobal);
                        resp.getOutputStream().flush();
                    } catch (Exception e) {
                        e.printStackTrace();
                        resp.sendRedirect("paiement?action=list&error=Erreur lors de la génération du rapport global.");
                    }
                    break;

            }
        } catch (Exception ex) {
            ex.printStackTrace();
            resp.sendRedirect("paiement?action=list&error=" + ex.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String action = req.getParameter("action");
            float montant = Float.parseFloat(req.getParameter("montantPayer"));
            Date datePaiement = dateFormat.parse(req.getParameter("datePaiement"));
            int locationId = Integer.parseInt(req.getParameter("locationId"));
            Location location = locationRepository.getById(locationId);

            // Calcul du statut
            double loyer = location.getUnite().getLoyerMensuel();
            String statut;
            if (montant >= loyer) {
                statut = "paye";
            } else if (montant > 0) {
                statut = "partiel";
            } else {
                statut = "retard";
            }

            switch (action) {
                case "save":
                    Paiement paiement = new Paiement(montant, datePaiement, statut, location);
                    paiementRepository.add(paiement);
                    break;

                case "update":
                    int id = Integer.parseInt(req.getParameter("id"));
                    Paiement paiementUpdate = paiementRepository.getById(id);
                    paiementUpdate.setMontantPayer(montant);
                    paiementUpdate.setDatePaiement(datePaiement);
                    paiementUpdate.setStatut(statut);
                    paiementUpdate.setLocation(location);
                    paiementRepository.update(paiementUpdate);
                    break;
            }

            resp.sendRedirect("paiement?action=list");

        } catch (Exception ex) {
            ex.printStackTrace();
            resp.sendRedirect("paiement?action=list&error=" + ex.getMessage());
        }
    }

}
