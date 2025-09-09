package sn.groupeisi.servlets;

import sn.groupeisi.model.*;
import sn.groupeisi.repository.DemandeLocationRepository;
import sn.groupeisi.repository.LocataireRepository;
import sn.groupeisi.repository.LocationRepository;
import sn.groupeisi.repository.UniteDeLocationRepository;
import sn.groupeisi.service.RapportService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@WebServlet("/location")
public class LocationServlet extends HttpServlet {

    private LocationRepository locationRepo = new LocationRepository();
    private LocataireRepository locataireRepo = new LocataireRepository();
    private UniteDeLocationRepository uniteRepo = new UniteDeLocationRepository();
    private DemandeLocationRepository demandeRepo = new DemandeLocationRepository();


    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = (req.getParameter("action") == null) ? "list" : req.getParameter("action");
        Utilisateur user = (Utilisateur) req.getSession().getAttribute("user");

        try {
            switch (action) {
                case "list":
                    List<Location> locations;
                    // Nettoyer d'abord les unités expirées
                    locationRepo.libererUnitesExpirees();
                    if (user != null && "ADMIN".equals(user.getRole())) {
                        locations = locationRepo.getAll();
                    } else if (user != null && "PROPRIETAIRE".equals(user.getRole())) {
                        locations = locationRepo.getByProprietaireId(user.getId());
                    } else if (user != null && "LOCATAIRE".equals(user.getRole())) {
                        locations = locationRepo.getByLocataireId(user.getId());
                    } else {
                        locations = List.of();
                        req.setAttribute("error", "Accès interdit !");
                    }
                    req.setAttribute("locations", locations);
                    req.getRequestDispatcher("location/location.jsp").forward(req, resp);
                    break;

                case "add":
                    req.setAttribute("locataires", locataireRepo.getAll());

                    if (user != null && "ADMIN".equals(user.getRole())) {
                        req.setAttribute("unites", uniteRepo.getAll());
                    } else if (user != null && "PROPRIETAIRE".equals(user.getRole())) {
                        req.setAttribute("unites", uniteRepo.getByProprietaireId(user.getId()));
                    }
                    req.getRequestDispatcher("location/addLocation.jsp").forward(req, resp);
                    break;

                case "edit":
                    int idEdit = Integer.parseInt(req.getParameter("id"));
                    Location location = locationRepo.getById(idEdit);
                    req.setAttribute("location", location);
                    req.setAttribute("locataires", locataireRepo.getAll());

                    if (user != null && "ADMIN".equals(user.getRole())) {
                        req.setAttribute("unites", uniteRepo.getAll());
                    } else if (user != null && "PROPRIETAIRE".equals(user.getRole())) {
                        req.setAttribute("unites", uniteRepo.getByProprietaireId(user.getId()));
                    }
                    req.getRequestDispatcher("location/addLocation.jsp").forward(req, resp);
                    break;

                case "delete":
                    int id= Integer.parseInt(req.getParameter("id"));
                    locationRepo.delete(id);
                    resp.sendRedirect("?action=list");
                    break;

                case "rapportGlobal":
                    List<Location> allLocations = locationRepo.getAll();
                    byte[] pdfLoc = RapportService.genererRapportLocations(allLocations);

                    resp.setContentType("application/pdf");
                    resp.setHeader("Content-Disposition", "attachment; filename=rapport_locations.pdf");
                    resp.getOutputStream().write(pdfLoc);
                    break;

                case "recu":
                    int idRecuLoc = Integer.parseInt(req.getParameter("id"));
                    Location locationRecu = locationRepo.getById(idRecuLoc);

                    try {
                        byte[] pdfLoca = RapportService.genererRecuLocation(locationRecu);
                        resp.setContentType("application/pdf");
                        resp.setHeader("Content-Disposition", "attachment; filename=recu_location_" + idRecuLoc + ".pdf");
                        resp.getOutputStream().write(pdfLoca);
                    } catch (Exception e) {
                        e.printStackTrace();
                        resp.sendRedirect("location?action=list&error=Erreur lors de la génération du reçu.");
                    }
                    break;

                case "rapportProprietaire":
                    if (user != null && "PROPRIETAIRE".equals(user.getRole())) {
                        List<Location> locationsProprio = locationRepo.getByProprietaireId(user.getId());
                        try {
                            byte[] pdf = RapportService.genererRapportLocations(locationsProprio);
                            resp.setContentType("application/pdf");
                            resp.setHeader("Content-Disposition", "attachment; filename=rapport_locations_proprietaire_" + user.getId() + ".pdf");
                            resp.getOutputStream().write(pdf);
                        } catch (Exception e) {
                            e.printStackTrace();
                            resp.sendRedirect("location?action=list&error=Erreur lors de la génération du rapport propriétaire.");
                        }
                    } else {
                        resp.sendRedirect("location?action=list&error=Accès interdit !");
                    }
                    break;



            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Erreur: " + e.getMessage());
        }
    }


    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = (req.getParameter("action") == null) ? "list" : req.getParameter("action");

        try {
            switch (action) {
                case "save":
                    String dateDebutStr = req.getParameter("dateDebut");
                    String dateFinStr = req.getParameter("dateFin");
                    int locataireId = Integer.parseInt(req.getParameter("locataireId"));
                    int uniteId = Integer.parseInt(req.getParameter("uniteId"));

                    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                    Date dateDebut = sdf.parse(dateDebutStr);
                    Date dateFin = sdf.parse(dateFinStr);

                    // Vérif disponibilité
                    if (!locationRepo.isUniteDisponible(uniteId, dateDebut, dateFin, null)) {
                        req.setAttribute("error", "L’unité n’est pas disponible dans cette période.");
                        req.setAttribute("locataires", locataireRepo.getAll());
                        req.setAttribute("unites", uniteRepo.getAll());
                        req.getRequestDispatcher("location/addLocation.jsp").forward(req, resp);
                        return;
                    }

                    Locataire locataire = locataireRepo.getById(locataireId);
                    UniteDeLocation unite = uniteRepo.getById(uniteId);

                    //Mise à jour de la demande
                    DemandeLocation demande = demandeRepo.findByLocataireAndUnite(locataireId, uniteId);
                    if (demande != null) {
                        demande.setStatut("VALIDÉE");
                        demandeRepo.updateStatut(demande.getId(), "VALIDÉE");
                    }


                    //rendre l'unité indisponible
                    uniteRepo.rendreIndisponible(uniteId);

                    Location newLocation = new Location(dateDebut, dateFin, locataire, unite);
                    locationRepo.add(newLocation);

                    resp.sendRedirect("location?action=list");
                    break;


                case "update":
                    int id = Integer.parseInt(req.getParameter("id"));
                    Location locUpdate = locationRepo.getById(id);

                    String dateDebutStrU = req.getParameter("dateDebut");
                    String dateFinStrU = req.getParameter("dateFin");
                    int locataireIdU = Integer.parseInt(req.getParameter("locataireId"));
                    int uniteIdU = Integer.parseInt(req.getParameter("uniteId"));

                    SimpleDateFormat sdfU = new SimpleDateFormat("yyyy-MM-dd");
                    Date dateDebutU = sdfU.parse(dateDebutStrU);
                    Date dateFinU = sdfU.parse(dateFinStrU);
                    Date aujourdHuiU = new Date();

                    // Vérification logique des dates
                    if (dateDebutU.after(dateFinU) || dateDebutU.equals(dateFinU)) {
                        req.setAttribute("error", "La date de début doit être strictement avant la date de fin.");
                        req.setAttribute("locataires", locataireRepo.getAll());
                        req.setAttribute("unites", uniteRepo.getAll());
                        req.setAttribute("location", locUpdate);
                        req.getRequestDispatcher("location/addLocation.jsp").forward(req, resp);
                        return;
                    }

                    if (dateDebutU.before(aujourdHuiU)) {
                        req.setAttribute("error", "La date de début ne peut pas être dans le passé.");
                        req.setAttribute("locataires", locataireRepo.getAll());
                        req.setAttribute("unites", uniteRepo.getAll());
                        req.setAttribute("location", locUpdate);
                        req.getRequestDispatcher("location/addLocation.jsp").forward(req, resp);
                        return;
                    }

                    // Vérif disponibilité (hors la location courante)
                    if (!locationRepo.isUniteDisponible(uniteIdU, dateDebutU, dateFinU, id)) {
                        req.setAttribute("error", "Impossible de modifier : l’unité est déjà réservée dans cette période.");
                        req.setAttribute("locataires", locataireRepo.getAll());
                        req.setAttribute("unites", uniteRepo.getAll());
                        req.setAttribute("location", locUpdate);
                        req.getRequestDispatcher("location/addLocation.jsp").forward(req, resp);
                        return;
                    }

                    Locataire locU = locataireRepo.getById(locataireIdU);
                    UniteDeLocation uniteU = uniteRepo.getById(uniteIdU);

                    locUpdate.setDateDebut(dateDebutU);
                    locUpdate.setDateFin(dateFinU);
                    locUpdate.setLocataire(locU);
                    locUpdate.setUnite(uniteU);

                    locationRepo.update(locUpdate);

                    resp.sendRedirect("location?action=list");
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Erreur: " + e.getMessage());
        }
    }

}