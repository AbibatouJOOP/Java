package sn.groupeisi.servlets;


import sn.groupeisi.model.Paiement;
import sn.groupeisi.repository.PaiementRepository;
import sn.groupeisi.service.RapportService;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/paiement/rapport")
public class RapportPaiementServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            PaiementRepository paiementRepository = new PaiementRepository();
            List<Paiement> paiements;

            // Vérifie rôle
            String role = (String) req.getSession().getAttribute("role");
            Integer userId = (Integer) req.getSession().getAttribute("userId");

            if ("PROPRIETAIRE".equals(role)) {
                paiements = paiementRepository.getByProprietaireId(userId);
            } else {
                // ADMIN => tous les paiements
                paiements = paiementRepository.getAll();
            }

            byte[] pdf = RapportService.genererRapportPaiements(paiements);

            resp.setContentType("application/pdf");
            resp.setHeader("Content-Disposition", "attachment; filename=rapport_paiements.pdf");
            resp.getOutputStream().write(pdf);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(500, "Erreur lors de la génération du rapport.");
        }
    }
}
