package sn.groupeisi.servlets;

import org.mindrot.jbcrypt.BCrypt;
import sn.groupeisi.model.Locataire;
import sn.groupeisi.model.Utilisateur;
import sn.groupeisi.repository.LocataireRepository;
import sn.groupeisi.repository.UtilisateurRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/locataire")
public class LocataireServlet extends HttpServlet {
    LocataireRepository locataireRepository=new LocataireRepository();
    UtilisateurRepository utilisateurRepository=new UtilisateurRepository();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException{
        String action = (req.getParameter("action") == null) ? "list" :req.getParameter("action");
        try {
            switch (action){
                case "list":
                    List<Locataire> locataires=locataireRepository.getAll();
                    req.setAttribute("locataires",locataires);
                    req.getRequestDispatcher("locataire/locataire.jsp").forward(req, resp);
                    break;
                case "add":
                    req.getRequestDispatcher("locataire/addLocataire.jsp").forward(req, resp);
                    break;
                case "delete":
                    int id= Integer.parseInt(req.getParameter("id"));
                    locataireRepository.delete(id);
                    resp.sendRedirect("?action=list");
                    break;
            }
        }catch (Exception ex){
            System.out.println("erreur :"+ex.getMessage());
        }
    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException{
        String action = (req.getParameter("action") == null) ? "list" :req.getParameter("action");
        try{
            switch (action){
                case "save":
                    String nomComplet = req.getParameter("nomComplet");
                    String email = req.getParameter("email");
                    String password = req.getParameter("password");
                    String role = "LOCATAIRE";
                    String tel = req.getParameter("tel");
                    String adresse = req.getParameter("adresse");
                    // haché le mot de passe
                    String passwordHaché = BCrypt.hashpw(password, BCrypt.gensalt());
                    Locataire loc=new Locataire(nomComplet,email,passwordHaché,role,adresse,tel);
                    locataireRepository.add(loc);
                    resp.sendRedirect("?action=list");
                    break;
            }
        }catch (Exception ex)
        {
            System.out.println("erreur:"+ex.getMessage());
        }
    }

}
