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

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private UtilisateurRepository utilisateurRepository = new UtilisateurRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("auth/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String nomComplet = req.getParameter("nomComplet");
            String email = req.getParameter("email");
            String password = req.getParameter("password");
            String role = req.getParameter("role");

            String passwordHache = BCrypt.hashpw(password, BCrypt.gensalt());

            Utilisateur user = new Utilisateur(nomComplet, email, passwordHache, role);
            utilisateurRepository.add(user);

            resp.sendRedirect("login?success=registered");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("register?error=" + e.getMessage());
        }
    }
}
