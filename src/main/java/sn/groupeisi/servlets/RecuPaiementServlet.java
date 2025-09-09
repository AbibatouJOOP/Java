package sn.groupeisi.servlets;

import sn.groupeisi.model.Paiement;
import sn.groupeisi.repository.PaiementRepository;
import sn.groupeisi.service.RapportService;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/paiement/recu")
public class RecuPaiementServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            PaiementRepository paiementRepository = new PaiementRepository();
            Paiement paiement = paiementRepository.getById(id);

            byte[] pdf = RapportService.genererRecuPaiement(paiement);

            resp.setContentType("application/pdf");
            resp.setHeader("Content-Disposition", "attachment; filename=recu_paiement_" + id + ".pdf");
            resp.getOutputStream().write(pdf);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(500, "Erreur lors de la génération du reçu.");
        }
    }
}

