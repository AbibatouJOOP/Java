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
    ImmeubleRepository immeubleRepository=new ImmeubleRepository();
    UtilisateurRepository utilisateurRepository=new UtilisateurRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException{
        String action= (req.getParameter("action")== null)? "list": req.getParameter("action");
        try{
            switch (action){
                case "list":
                    List<Immeuble> immeubles=immeubleRepository.getAll();
                    req.setAttribute("immeubles",immeubles);
                    req.getRequestDispatcher("immeuble/immeuble.jsp").forward(req, resp);
                    break;
                case "add":
                    List<Utilisateur> proprietaires=utilisateurRepository.getAllProprietaires();
                    req.setAttribute("proprietaires",proprietaires);
                    req.getRequestDispatcher("immeuble/addImmeuble.jsp").forward(req, resp);
                    break;

            }
        }catch (Exception ex){
            System.out.println("erreur : "+ex.getMessage());
        }
    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException{
        String action=(req.getParameter("action")== null)? "list":req.getParameter("action");
        try {
            switch (action){
                case "save":
                    String nom= req.getParameter("nom");
                    String adresse = req.getParameter("adresse");
                    String description= req.getParameter("description");
                    int idProprietaire= Integer.parseInt(req.getParameter("proprietaireId"));
                    String[] listEquipements= new String[]{req.getParameter("equipements")};
                    List<String> equipements = new ArrayList<>();
                    if(listEquipements != null){
                        for(String e : listEquipements){
                            equipements.add(e);
                        }
                    }
                    Utilisateur proprietaire= utilisateurRepository.getById(idProprietaire);
                   // Immeuble immeuble=new Immeuble(nom,description,adresse,equipements,proprietaire);
            }
        }catch (Exception ex){
            System.out.println("erreur: "+ex.getMessage());
        }
    }
}
