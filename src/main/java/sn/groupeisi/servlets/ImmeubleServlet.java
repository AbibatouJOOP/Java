package sn.groupeisi.servlets;

import sn.groupeisi.model.Immeuble;
import sn.groupeisi.model.Locataire;
import sn.groupeisi.model.Utilisateur;
import sn.groupeisi.repository.ImmeubleRepository;
import sn.groupeisi.repository.UtilisateurRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/immeuble")
public class ImmeubleServlet extends HttpServlet {
    ImmeubleRepository immeubleRepository = new ImmeubleRepository();
    UtilisateurRepository utilisateurRepository = new UtilisateurRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = (req.getParameter("action") == null) ? "list" : req.getParameter("action");
        Utilisateur user = (Utilisateur) req.getSession().getAttribute("user");
        try {
            switch (action) {
                case "list":
                    List<Immeuble> immeubles;
                    if (user != null && "ADMIN".equals(user.getRole())) {
                        // ADMIN voit tout
                        immeubles = immeubleRepository.getAll();
                    } else if (user != null && "PROPRIETAIRE".equals(user.getRole())) {
                        // PROPRIETAIRE voit seulement ses immeubles
                        immeubles = immeubleRepository.getByProprietaireId(user.getId());
                    } else {
                        // autres rôles (ex: LOCATAIRE) -> pas d'accès
                        immeubles = new ArrayList<>();
                        req.setAttribute("error", "Accès interdit !");
                    }

                    req.setAttribute("immeubles", immeubles);

                    String success = req.getParameter("success");
                    String error = req.getParameter("error");
                    if (success != null) req.setAttribute("success", success);
                    if (error != null) req.setAttribute("error", error);

                    req.getRequestDispatcher("immeuble/immeuble.jsp").forward(req, resp);
                    break;


                case "add":
                    if ("ADMIN".equals(user.getRole())) {
                        // Admin peut choisir n'importe quel propriétaire
                        req.setAttribute("proprietaires", utilisateurRepository.getAllProprietaires());
                    } else if ("PROPRIETAIRE".equals(user.getRole())) {
                        // Propriétaire ne peut choisir que lui-même
                        List<Utilisateur> proprietaires = new ArrayList<>();
                        proprietaires.add(user);
                        req.setAttribute("proprietaires", proprietaires);
                    }
                    req.getRequestDispatcher("immeuble/addImmeuble.jsp").forward(req, resp);
                    break;


                case "edit":
                    int id = Integer.parseInt(req.getParameter("id"));
                    Immeuble immeuble = immeubleRepository.getById(id);
                    req.setAttribute("immeuble", immeuble);
                    req.setAttribute("proprietaires", utilisateurRepository.getAllProprietaires());
                    req.getRequestDispatcher("immeuble/addImmeuble.jsp").forward(req, resp);
                    break;

                case "delete":
                    int idDelete = Integer.parseInt(req.getParameter("id"));
                    Immeuble im = immeubleRepository.getById(idDelete);
                    if (im != null) {
                        immeubleRepository.delete(idDelete);
                        resp.sendRedirect("immeuble?action=list&success=Immeuble supprimé avec succès !");
                    } else {
                        resp.sendRedirect("immeuble?action=list&error=Immeuble introuvable !");
                    }
                    break;
            }
        } catch (Exception ex) {
            ex.printStackTrace();
            resp.sendRedirect("immeuble?action=list&error=Erreur : " + ex.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = (req.getParameter("action") == null) ? "list" : req.getParameter("action");

        try {
            switch (action) {
                case "save":
                    String nom = req.getParameter("nom");
                    String adresse = req.getParameter("adresse");
                    String description = req.getParameter("description");
                    int idProprietaire = Integer.parseInt(req.getParameter("proprietaireId"));

                    String[] listEquipements = req.getParameterValues("equipements");
                    List<String> equipements = new ArrayList<>();
                    if (listEquipements != null) {
                        for (String e : listEquipements) {
                            equipements.add(e);
                        }
                    }

                    Utilisateur proprietaire = utilisateurRepository.getById(idProprietaire);

                    Immeuble immeuble = new Immeuble(nom, adresse, description, equipements, proprietaire);
                    immeubleRepository.add(immeuble);

                    resp.sendRedirect("immeuble?action=list&success=Immeuble ajouté avec succès !");
                    break;

                case "update":
                    int id = Integer.parseInt(req.getParameter("id"));
                    Immeuble immeubleUpdate = immeubleRepository.getById(id);

                    String nomU = req.getParameter("nom");
                    String adresseU = req.getParameter("adresse");
                    String descriptionU = req.getParameter("description");
                    int idProprietaireU = Integer.parseInt(req.getParameter("proprietaireId"));

                    String[] listEquipementsU = req.getParameterValues("equipements");
                    List<String> equipementsU = new ArrayList<>();
                    if (listEquipementsU != null) {
                        for (String e : listEquipementsU) {
                            equipementsU.add(e);
                        }
                    }

                    Utilisateur proprietaireU = utilisateurRepository.getById(idProprietaireU);

                    immeubleUpdate.setNom(nomU);
                    immeubleUpdate.setAdresse(adresseU);
                    immeubleUpdate.setDescription(descriptionU);
                    immeubleUpdate.setEquipements(equipementsU);
                    immeubleUpdate.setProprietaire(proprietaireU);

                    immeubleRepository.update(immeubleUpdate);

                    resp.sendRedirect("immeuble?action=list&success=Immeuble mis à jour avec succès !");
                    break;
            }
        } catch (Exception ex) {
            ex.printStackTrace();
            resp.sendRedirect("immeuble?action=list&error=Erreur : " + ex.getMessage());
        }
    }
}