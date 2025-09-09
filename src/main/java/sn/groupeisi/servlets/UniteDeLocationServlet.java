package sn.groupeisi.servlets;

import sn.groupeisi.model.Immeuble;
import sn.groupeisi.model.UniteDeLocation;
import sn.groupeisi.model.Utilisateur;
import sn.groupeisi.repository.ImmeubleRepository;
import sn.groupeisi.repository.UniteDeLocationRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import java.util.List;
import java.io.IOException;

@WebServlet("/unite")

public class UniteDeLocationServlet extends HttpServlet {
    private UniteDeLocationRepository uniteRepo = new UniteDeLocationRepository();
    private ImmeubleRepository immeubleRepo = new ImmeubleRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action") != null ? req.getParameter("action") : "list";

        //Récupérer l’utilisateur connecté
        Utilisateur user = (Utilisateur) req.getSession().getAttribute("user");

        switch (action) {
            case "list":
                List<UniteDeLocation> unites;
                if (user != null && "ADMIN".equals(user.getRole())) {
                    unites = uniteRepo.getAll();
                } else if (user != null && "PROPRIETAIRE".equals(user.getRole())) {
                    unites = uniteRepo.getByProprietaireId(user.getId());
                } else if (user != null && "LOCATAIRE".equals(user.getRole())) {
                    unites = uniteRepo.getDisponibles();
                } else {
                    unites = List.of();
                    req.setAttribute("error", "Accès interdit !");
                }

                req.setAttribute("unites", unites);
                req.getRequestDispatcher("unite/unite.jsp").forward(req, resp);
                break;


            case "add":
                if (user != null && "ADMIN".equals(user.getRole())) {
                    req.setAttribute("immeubles", immeubleRepo.getAll());
                } else if (user != null && "PROPRIETAIRE".equals(user.getRole())) {
                    // Seuls ses immeubles
                    List<Immeuble> immeublesProp = immeubleRepo.getByProprietaireId(user.getId());
                    req.setAttribute("immeubles", immeublesProp);
                }
                req.getRequestDispatcher("unite/addUnite.jsp").forward(req, resp);
                break;

            case "edit":
                int id = Integer.parseInt(req.getParameter("id"));
                UniteDeLocation unite = uniteRepo.getById(id);
                req.setAttribute("unite", unite);

                if (user != null && "ADMIN".equals(user.getRole())) {
                    req.setAttribute("immeubles", immeubleRepo.getAll());
                } else if (user != null && "PROPRIETAIRE".equals(user.getRole())) {
                    List<Immeuble> immeublesProp = immeubleRepo.getByProprietaireId(user.getId());
                    req.setAttribute("immeubles", immeublesProp);
                }

                req.getRequestDispatcher("unite/addUnite.jsp").forward(req, resp);
                break;

            case "delete":
                int deleteId = Integer.parseInt(req.getParameter("id"));
                UniteDeLocation u = uniteRepo.getById(deleteId);

                if (user != null && ("ADMIN".equals(user.getRole()) ||
                        ("PROPRIETAIRE".equals(user.getRole()) && u.getImmeuble().getProprietaire().getId() == user.getId()))) {
                    uniteRepo.delete(deleteId);
                    resp.sendRedirect("unite?action=list&success=Unité supprimée avec succès !");
                } else {
                    resp.sendRedirect("unite?action=list&error=Accès interdit !");
                }
                break;

            case "listDispo":
                List<UniteDeLocation> dispo = uniteRepo.getAll()
                        .stream()
                        .filter(UniteDeLocation::isDisponibilite)
                        .toList();
                req.setAttribute("unites", dispo);
                req.getRequestDispatcher("unite/uniteDispo.jsp").forward(req, resp);
                break;

        }
    }


    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action") != null ? req.getParameter("action") : "list";
        //Récupérer l’utilisateur connecté
        Utilisateur user = (Utilisateur) req.getSession().getAttribute("user");
        switch (action) {
            case "save":
                int immeubleId = Integer.parseInt(req.getParameter("immeubleId"));
                Immeuble immeuble = immeubleRepo.getById(immeubleId);

                if (user != null && ("ADMIN".equals(user.getRole()) ||
                        ("PROPRIETAIRE".equals(user.getRole()) && immeuble.getProprietaire().getId() == user.getId()))) {

                    String numero = req.getParameter("numero");
                    int nombrePieces = Integer.parseInt(req.getParameter("nombrePieces"));
                    double superficie = Double.parseDouble(req.getParameter("superficie"));
                    double loyer = Double.parseDouble(req.getParameter("loyerMensuel"));

                    UniteDeLocation unite = new UniteDeLocation(numero, nombrePieces, superficie, loyer, immeuble);
                    uniteRepo.add(unite);

                    resp.sendRedirect("unite?action=list&success=Unité ajoutée avec succès !");
                } else {
                    resp.sendRedirect("unite?action=list&error=Accès interdit !");
                }
                break;


            case "update":
                int id = Integer.parseInt(req.getParameter("id"));
                UniteDeLocation u = uniteRepo.getById(id);
                u.setNumero(req.getParameter("numero"));
                u.setNombrePieces(Integer.parseInt(req.getParameter("nombrePieces")));
                u.setSuperficie(Double.parseDouble(req.getParameter("superficie")));
                u.setDisponibilite(req.getParameter("disponibilite") != null);
                u.setLoyerMensuel(Double.parseDouble(req.getParameter("loyerMensuel")));
                int immId = Integer.parseInt(req.getParameter("immeubleId"));
                u.setImmeuble(immeubleRepo.getById(immId));
                uniteRepo.update(u);
                resp.sendRedirect("unite?action=list");
                break;
        }
    }
}

