package sn.groupeisi.servlets;

import org.mindrot.jbcrypt.BCrypt;
import sn.groupeisi.model.Utilisateur;
import sn.groupeisi.repository.UtilisateurRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
@WebServlet("/utilisateur")

public class UtilisateurServlet extends HttpServlet {
    UtilisateurRepository utilisateurRepository = new UtilisateurRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = (req.getParameter("action") == null) ? "list" :req.getParameter("action");
        try {
            switch (action){
                case "list":
                    List<Utilisateur> users = utilisateurRepository.getAll();
                    req.setAttribute("users", users);
                    System.out.println(users);
                    req.getRequestDispatcher("utilisateur/utilisateur.jsp").forward(req, resp);
                    break;
                case "add":
                    req.getRequestDispatcher("utilisateur/addUtilisateur.jsp").forward(req, resp);
                    break;
                case "delete":
                    int id = Integer.parseInt(req.getParameter("id"));
                    utilisateurRepository.delete(id);
                    resp.sendRedirect("?action=list");
                    break;
                case "edit":
                    int idEdit = Integer.parseInt(req.getParameter("id"));
                    Utilisateur utilisateur = utilisateurRepository.getById(idEdit);
                    req.setAttribute("utilisateur", utilisateur);
                    req.getRequestDispatcher("utilisateur/addUtilisateur.jsp").forward(req, resp);
                    break;
            }
        }catch (Exception ex){
            System.out.println("erreur :"+ex.getMessage());
        }
    }

    @Override
    protected void  doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action= req.getParameter("action");
        switch (action){
            case "save":
                String nomComplet = req.getParameter("nomComplet");
                String email = req.getParameter("email");
                String password = req.getParameter("password");
                String role = req.getParameter("role");
                // haché le mot de passe
                String passwordHaché = BCrypt.hashpw(password, BCrypt.gensalt());

                Utilisateur user = new Utilisateur(nomComplet, email, passwordHaché, role);
                utilisateurRepository.add(user);

                resp.sendRedirect("?action=list");
                break;
        }
    }
}
