package sn.groupeisi.servlets;


import org.mindrot.jbcrypt.BCrypt;
import sn.groupeisi.model.Utilisateur;
import sn.groupeisi.repository.UtilisateurRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private UtilisateurRepository utilisateurRepository = new UtilisateurRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("auth/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        try {
            Utilisateur user = utilisateurRepository
                    .getAll()
                    .stream()
                    .filter(u -> u.getEmail().equals(email))
                    .findFirst()
                    .orElse(null);

            if (user != null && BCrypt.checkpw(password, user.getPassword())) {
                HttpSession session = req.getSession();
                session.setAttribute("user", user);

                // Redirection selon le rôle
                switch (user.getRole()) {
                    case "ADMIN":
                        resp.sendRedirect("dashboard/dashboard.jsp");
                        break;
                    case "PROPRIETAIRE":
                        resp.sendRedirect("dashboard/dashboard.jsp");
                        break;
                    case "LOCATAIRE":
                        resp.sendRedirect("dashboard/dashboard.jsp");
                        break;
                    default:
                        resp.sendRedirect("login.jsp?error=roleInvalide");
                }

            } else {
                resp.sendRedirect("login?error=invalid");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("login?error=" + e.getMessage());
        }
    }
}
