package sn.groupeisi.service;

import com.itextpdf.text.*;
import com.itextpdf.text.pdf.PdfPCell;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;
import com.itextpdf.text.pdf.draw.LineSeparator;
import sn.groupeisi.model.Location;
import sn.groupeisi.model.Paiement;

import java.io.ByteArrayOutputStream;
import java.text.DecimalFormat;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

public class RapportService {

    // Palette de couleurs professionnelle
    private static final BaseColor COULEUR_PRIMAIRE = new BaseColor(52, 73, 94);      // Bleu ardoise
    private static final BaseColor COULEUR_SECONDAIRE = new BaseColor(41, 128, 185);  // Bleu ciel
    private static final BaseColor COULEUR_ACCENT = new BaseColor(46, 204, 113);      // Vert
    private static final BaseColor COULEUR_ALERTE = new BaseColor(231, 76, 60);       // Rouge
    private static final BaseColor COULEUR_WARNING = new BaseColor(230, 126, 34);     // Orange
    private static final BaseColor COULEUR_GRIS_CLAIR = new BaseColor(236, 240, 241); // Gris très clair
    private static final BaseColor COULEUR_GRIS_FONCE = new BaseColor(149, 165, 166); // Gris foncé

    // Polices améliorées
    private static final Font FONT_TITRE_PRINCIPAL = new Font(Font.FontFamily.HELVETICA, 24, Font.BOLD, COULEUR_PRIMAIRE);
    private static final Font FONT_SOUS_TITRE = new Font(Font.FontFamily.HELVETICA, 16, Font.BOLD, COULEUR_SECONDAIRE);
    private static final Font FONT_HEADER_TABLE = new Font(Font.FontFamily.HELVETICA, 11, Font.BOLD, BaseColor.WHITE);
    private static final Font FONT_CELL_NORMAL = new Font(Font.FontFamily.HELVETICA, 10);
    private static final Font FONT_CELL_BOLD = new Font(Font.FontFamily.HELVETICA, 10, Font.BOLD);
    private static final Font FONT_LABEL = new Font(Font.FontFamily.HELVETICA, 12, Font.BOLD, COULEUR_PRIMAIRE);
    private static final Font FONT_VALUE = new Font(Font.FontFamily.HELVETICA, 12);
    private static final Font FONT_FOOTER = new Font(Font.FontFamily.HELVETICA, 8, Font.ITALIC, COULEUR_GRIS_FONCE);

    // Formatters
    private static final DecimalFormat FORMAT_MONTANT = new DecimalFormat("#,##0");
    private static final SimpleDateFormat FORMAT_DATE = new SimpleDateFormat("dd/MM/yyyy");
    private static final SimpleDateFormat FORMAT_DATETIME = new SimpleDateFormat("dd/MM/yyyy HH:mm");

    /**
     * Générer un reçu individuel avec design professionnel
     */
    public static byte[] genererRecuPaiement(Paiement paiement) throws Exception {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        Document document = new Document(PageSize.A4);
        PdfWriter.getInstance(document, baos);
        document.open();

        // En-tête avec logo virtuel et informations de l'entreprise
        ajouterEnTeteRecu(document);

        // Titre principal
        Paragraph titre = new Paragraph("REÇU DE PAIEMENT", FONT_TITRE_PRINCIPAL);
        titre.setAlignment(Element.ALIGN_CENTER);
        titre.setSpacingAfter(20);
        document.add(titre);

        // Numéro de reçu et date
        PdfPTable infoTable = new PdfPTable(2);
        infoTable.setWidthPercentage(100);
        infoTable.setSpacingAfter(20);

        PdfPCell cellNumero = new PdfPCell();
        cellNumero.setBorder(Rectangle.NO_BORDER);
        cellNumero.addElement(new Paragraph("N° Reçu: #" + String.format("%06d", paiement.getId()), FONT_CELL_BOLD));

        PdfPCell cellDate = new PdfPCell();
        cellDate.setBorder(Rectangle.NO_BORDER);
        cellDate.setHorizontalAlignment(Element.ALIGN_RIGHT);
        cellDate.addElement(new Paragraph("Date: " + FORMAT_DATETIME.format(new Date()), FONT_CELL_NORMAL));

        infoTable.addCell(cellNumero);
        infoTable.addCell(cellDate);
        document.add(infoTable);

        // Section informations du locataire
        if (paiement.getLocation() != null) {
            ajouterSectionLocataire(document, paiement);
        }

        // Section détails du paiement
        ajouterSectionPaiement(document, paiement);

        // Section récapitulatif financier
        ajouterRecapitulatifFinancier(document, paiement);

        // Pied de page
        ajouterPiedDePageRecu(document);

        document.close();
        return baos.toByteArray();
    }

    /**
     * Générer un rapport global avec design moderne
     */
    public static byte[] genererRapportPaiements(List<Paiement> paiements) throws Exception {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        Document document = new Document(PageSize.A4.rotate());
        PdfWriter.getInstance(document, baos);
        document.open();

        // En-tête du rapport
        ajouterEnTeteRapport(document, paiements.size());

        // Titre principal
        Paragraph titre = new Paragraph("RAPPORT GLOBAL DES PAIEMENTS", FONT_TITRE_PRINCIPAL);
        titre.setAlignment(Element.ALIGN_CENTER);
        titre.setSpacingAfter(20);
        document.add(titre);

        // Statistiques générales
        ajouterStatistiquesGenerales(document, paiements);

        // Tableau des paiements
        ajouterTableauPaiements(document, paiements);

        // Pied de page
        ajouterPiedDePageRapport(document);

        document.close();
        return baos.toByteArray();
    }

    /**
     * Ajouter l'en-tête du reçu
     */
    private static void ajouterEnTeteRecu(Document document) throws DocumentException {
        PdfPTable headerTable = new PdfPTable(2);
        headerTable.setWidthPercentage(100);
        headerTable.setSpacingAfter(20);

        // Logo/Nom de l'entreprise (côté gauche)
        PdfPCell logoCell = new PdfPCell();
        logoCell.setBorder(Rectangle.NO_BORDER);
        logoCell.addElement(new Paragraph("PropertyManager", new Font(Font.FontFamily.HELVETICA, 18, Font.BOLD, COULEUR_PRIMAIRE)));
        logoCell.addElement(new Paragraph("Gestion Immobilière", new Font(Font.FontFamily.HELVETICA, 12, Font.ITALIC, COULEUR_GRIS_FONCE)));

        // Informations de contact (côté droit)
        PdfPCell contactCell = new PdfPCell();
        contactCell.setBorder(Rectangle.NO_BORDER);
        contactCell.setHorizontalAlignment(Element.ALIGN_RIGHT);
        contactCell.addElement(new Paragraph("Dakar, Sénégal", FONT_CELL_NORMAL));
        contactCell.addElement(new Paragraph("Tel: +221 XX XXX XX XX", FONT_CELL_NORMAL));
        contactCell.addElement(new Paragraph("Email: contact@propertymanager.sn", FONT_CELL_NORMAL));

        headerTable.addCell(logoCell);
        headerTable.addCell(contactCell);
        document.add(headerTable);

        // Ligne de séparation
        LineSeparator line = new LineSeparator();
        line.setLineColor(COULEUR_SECONDAIRE);
        line.setLineWidth(2);
        document.add(new Chunk(line));
        document.add(new Paragraph(" ")); // Espace
    }

    /**
     * Ajouter la section informations du locataire
     */
    private static void ajouterSectionLocataire(Document document, Paiement paiement) throws DocumentException {
        Paragraph sousTitle = new Paragraph("INFORMATIONS LOCATAIRE", FONT_SOUS_TITRE);
        sousTitle.setSpacingAfter(10);
        document.add(sousTitle);

        PdfPTable locataireTable = new PdfPTable(2);
        locataireTable.setWidthPercentage(100);
        locataireTable.setWidths(new int[]{1, 2});
        locataireTable.setSpacingAfter(15);

        ajouterLigneInfo(locataireTable, "Nom complet:", paiement.getLocation().getLocataire().getNomComplet());
        ajouterLigneInfo(locataireTable, "Unité:", paiement.getLocation().getUnite().getNumero() + " - " + paiement.getLocation().getUnite().getImmeuble().getNom());
        ajouterLigneInfo(locataireTable, "Période location:",
                FORMAT_DATE.format(paiement.getLocation().getDateDebut()) + " → " +
                        FORMAT_DATE.format(paiement.getLocation().getDateFin()));

        document.add(locataireTable);
    }

    /**
     * Ajouter la section détails du paiement
     */
    private static void ajouterSectionPaiement(Document document, Paiement paiement) throws DocumentException {
        Paragraph sousTitle = new Paragraph("DÉTAILS DU PAIEMENT", FONT_SOUS_TITRE);
        sousTitle.setSpacingAfter(10);
        document.add(sousTitle);

        PdfPTable paiementTable = new PdfPTable(2);
        paiementTable.setWidthPercentage(100);
        paiementTable.setWidths(new int[]{1, 2});
        paiementTable.setSpacingAfter(15);

        ajouterLigneInfo(paiementTable, "Date paiement:", FORMAT_DATE.format(paiement.getDatePaiement()));
        ajouterLigneInfo(paiementTable, "Montant payé:", FORMAT_MONTANT.format(paiement.getMontantPayer()) + " FCFA");
        ajouterLigneInfo(paiementTable, "Statut:", paiement.getStatut());

        document.add(paiementTable);
    }

    /**
     * Ajouter le récapitulatif financier
     */
    private static void ajouterRecapitulatifFinancier(Document document, Paiement paiement) throws DocumentException {
        if (paiement.getLocation() == null || paiement.getLocation().getUnite() == null) return;

        double loyer = paiement.getLocation().getUnite().getLoyerMensuel();
        double montantPaye = paiement.getMontantPayer();
        double montantRestant = Math.max(loyer - montantPaye, 0);

        Paragraph sousTitle = new Paragraph("RÉCAPITULATIF FINANCIER", FONT_SOUS_TITRE);
        sousTitle.setSpacingAfter(10);
        document.add(sousTitle);

        PdfPTable recapTable = new PdfPTable(2);
        recapTable.setWidthPercentage(100);
        recapTable.setSpacingAfter(20);

        // Loyer mensuel
        PdfPCell cellLoyerLabel = new PdfPCell(new Phrase("Loyer mensuel:", FONT_LABEL));
        cellLoyerLabel.setBorder(Rectangle.NO_BORDER);
        cellLoyerLabel.setBackgroundColor(COULEUR_GRIS_CLAIR);
        cellLoyerLabel.setPadding(8);

        PdfPCell cellLoyerValue = new PdfPCell(new Phrase(FORMAT_MONTANT.format(loyer) + " FCFA", FONT_VALUE));
        cellLoyerValue.setBorder(Rectangle.NO_BORDER);
        cellLoyerValue.setBackgroundColor(COULEUR_GRIS_CLAIR);
        cellLoyerValue.setPadding(8);

        // Montant payé
        PdfPCell cellPayeLabel = new PdfPCell(new Phrase("Montant payé:", FONT_LABEL));
        cellPayeLabel.setBorder(Rectangle.NO_BORDER);
        cellPayeLabel.setPadding(8);

        PdfPCell cellPayeValue = new PdfPCell(new Phrase(FORMAT_MONTANT.format(montantPaye) + " FCFA",
                new Font(Font.FontFamily.HELVETICA, 12, Font.BOLD, COULEUR_ACCENT)));
        cellPayeValue.setBorder(Rectangle.NO_BORDER);
        cellPayeValue.setPadding(8);

        // Montant restant
        PdfPCell cellRestantLabel = new PdfPCell(new Phrase("Montant restant:", FONT_LABEL));
        cellRestantLabel.setBorder(Rectangle.NO_BORDER);
        cellRestantLabel.setBackgroundColor(COULEUR_GRIS_CLAIR);
        cellRestantLabel.setPadding(8);

        BaseColor couleurRestant = montantRestant > 0 ? COULEUR_ALERTE : COULEUR_ACCENT;
        PdfPCell cellRestantValue = new PdfPCell(new Phrase(FORMAT_MONTANT.format(montantRestant) + " FCFA",
                new Font(Font.FontFamily.HELVETICA, 12, Font.BOLD, couleurRestant)));
        cellRestantValue.setBorder(Rectangle.NO_BORDER);
        cellRestantValue.setBackgroundColor(COULEUR_GRIS_CLAIR);
        cellRestantValue.setPadding(8);

        recapTable.addCell(cellLoyerLabel);
        recapTable.addCell(cellLoyerValue);
        recapTable.addCell(cellPayeLabel);
        recapTable.addCell(cellPayeValue);
        recapTable.addCell(cellRestantLabel);
        recapTable.addCell(cellRestantValue);

        document.add(recapTable);

        // Message selon le statut
        if (montantRestant > 0) {
            Paragraph alerte = new Paragraph("⚠️ Paiement incomplet - Montant restant dû",
                    new Font(Font.FontFamily.HELVETICA, 11, Font.BOLD, COULEUR_ALERTE));
            alerte.setAlignment(Element.ALIGN_CENTER);
            alerte.setSpacingAfter(10);
            document.add(alerte);
        } else {
            Paragraph confirme = new Paragraph("✅ Paiement intégral effectué",
                    new Font(Font.FontFamily.HELVETICA, 11, Font.BOLD, COULEUR_ACCENT));
            confirme.setAlignment(Element.ALIGN_CENTER);
            confirme.setSpacingAfter(10);
            document.add(confirme);
        }
    }

    /**
     * Ajouter l'en-tête du rapport global
     */
    private static void ajouterEnTeteRapport(Document document, int nombrePaiements) throws DocumentException {
        PdfPTable headerTable = new PdfPTable(3);
        headerTable.setWidthPercentage(100);
        headerTable.setWidths(new int[]{2, 3, 2});
        headerTable.setSpacingAfter(20);

        // Logo
        PdfPCell logoCell = new PdfPCell();
        logoCell.setBorder(Rectangle.NO_BORDER);
        logoCell.addElement(new Paragraph("PropertyManager", new Font(Font.FontFamily.HELVETICA, 16, Font.BOLD, COULEUR_PRIMAIRE)));

        // Informations centrales
        PdfPCell infoCell = new PdfPCell();
        infoCell.setBorder(Rectangle.NO_BORDER);
        infoCell.setHorizontalAlignment(Element.ALIGN_CENTER);
        infoCell.addElement(new Paragraph("Rapport généré le: " + FORMAT_DATETIME.format(new Date()), FONT_CELL_NORMAL));
        infoCell.addElement(new Paragraph("Nombre de paiements: " + nombrePaiements, FONT_CELL_BOLD));

        // Date/heure
        PdfPCell dateCell = new PdfPCell();
        dateCell.setBorder(Rectangle.NO_BORDER);
        dateCell.setHorizontalAlignment(Element.ALIGN_RIGHT);
        dateCell.addElement(new Paragraph("Page 1", FONT_CELL_NORMAL));

        headerTable.addCell(logoCell);
        headerTable.addCell(infoCell);
        headerTable.addCell(dateCell);
        document.add(headerTable);
    }

    /**
     * Ajouter les statistiques générales
     */
    private static void ajouterStatistiquesGenerales(Document document, List<Paiement> paiements) throws DocumentException {
        // Calcul des statistiques
        double totalPaye = 0;
        double totalRestant = 0;
        int paiementsComplets = 0;

        for (Paiement p : paiements) {
            totalPaye += p.getMontantPayer();
            if (p.getLocation() != null && p.getLocation().getUnite() != null) {
                double loyer = p.getLocation().getUnite().getLoyerMensuel();
                double restant = Math.max(loyer - p.getMontantPayer(), 0);
                totalRestant += restant;
                if (restant == 0) paiementsComplets++;
            }
        }

        Paragraph sousTitle = new Paragraph("STATISTIQUES GÉNÉRALES", FONT_SOUS_TITRE);
        sousTitle.setSpacingAfter(15);
        document.add(sousTitle);

        PdfPTable statsTable = new PdfPTable(4);
        statsTable.setWidthPercentage(100);
        statsTable.setSpacingAfter(20);

        // Total payé
        ajouterCelluleStat(statsTable, "Total Encaissé", FORMAT_MONTANT.format(totalPaye) + " FCFA", COULEUR_ACCENT);

        // Total restant
        ajouterCelluleStat(statsTable, "Total Restant", FORMAT_MONTANT.format(totalRestant) + " FCFA",
                totalRestant > 0 ? COULEUR_ALERTE : COULEUR_ACCENT);

        // Paiements complets
        ajouterCelluleStat(statsTable, "Paiements Complets", paiementsComplets + "/" + paiements.size(), COULEUR_SECONDAIRE);

        // Taux de recouvrement
        double tauxRecouvrement = paiements.size() > 0 ? (double) paiementsComplets / paiements.size() * 100 : 0;
        ajouterCelluleStat(statsTable, "Taux Recouvrement", String.format("%.1f%%", tauxRecouvrement), COULEUR_PRIMAIRE);

        document.add(statsTable);
    }

    /**
     * Ajouter le tableau des paiements
     */
    private static void ajouterTableauPaiements(Document document, List<Paiement> paiements) throws DocumentException {
        Paragraph sousTitle = new Paragraph("DÉTAIL DES PAIEMENTS", FONT_SOUS_TITRE);
        sousTitle.setSpacingAfter(15);
        document.add(sousTitle);

        PdfPTable table = new PdfPTable(8);
        table.setWidthPercentage(100);
        table.setWidths(new int[]{1, 2, 2, 2, 2, 3, 3, 2});

        // En-têtes avec style amélioré
        String[] headers = {"ID", "Date", "Montant Payé", "Montant Restant", "Statut", "Locataire", "Unité", "Période"};
        for (String header : headers) {
            PdfPCell cell = new PdfPCell(new Phrase(header, FONT_HEADER_TABLE));
            cell.setBackgroundColor(COULEUR_PRIMAIRE);
            cell.setHorizontalAlignment(Element.ALIGN_CENTER);
            cell.setPadding(10);
            cell.setBorder(Rectangle.NO_BORDER);
            table.addCell(cell);
        }

        // Contenu avec alternance de couleurs
        for (int i = 0; i < paiements.size(); i++) {
            Paiement p = paiements.get(i);
            BaseColor bgColor = (i % 2 == 0) ? BaseColor.WHITE : COULEUR_GRIS_CLAIR;

            // ID
            ajouterCelluleTableau(table, String.valueOf(p.getId()), FONT_CELL_BOLD, bgColor, Element.ALIGN_CENTER);

            // Date
            ajouterCelluleTableau(table, FORMAT_DATE.format(p.getDatePaiement()), FONT_CELL_NORMAL, bgColor, Element.ALIGN_CENTER);

            // Montant payé
            ajouterCelluleTableau(table, FORMAT_MONTANT.format(p.getMontantPayer()), FONT_CELL_NORMAL, bgColor, Element.ALIGN_RIGHT);

            // Montant restant
            double montantRestant = 0;
            if (p.getLocation() != null && p.getLocation().getUnite() != null) {
                double loyer = p.getLocation().getUnite().getLoyerMensuel();
                montantRestant = Math.max(loyer - p.getMontantPayer(), 0);
            }

            BaseColor couleurMontant = montantRestant > 0 ? COULEUR_ALERTE : COULEUR_ACCENT;
            Font fontMontant = new Font(Font.FontFamily.HELVETICA, 10, Font.BOLD, couleurMontant);
            ajouterCelluleTableau(table, FORMAT_MONTANT.format(montantRestant), fontMontant, bgColor, Element.ALIGN_RIGHT);

            // Statut
            ajouterCelluleTableau(table, p.getStatut(), FONT_CELL_NORMAL, bgColor, Element.ALIGN_CENTER);

            // Locataire et informations
            if (p.getLocation() != null) {
                ajouterCelluleTableau(table, p.getLocation().getLocataire().getNomComplet(), FONT_CELL_NORMAL, bgColor, Element.ALIGN_LEFT);

                String unite = p.getLocation().getUnite().getNumero() + " - " +
                        p.getLocation().getUnite().getImmeuble().getNom();
                ajouterCelluleTableau(table, unite, FONT_CELL_NORMAL, bgColor, Element.ALIGN_LEFT);

                String periode = FORMAT_DATE.format(p.getLocation().getDateDebut()) + "\n→ " +
                        FORMAT_DATE.format(p.getLocation().getDateFin());
                ajouterCelluleTableau(table, periode, new Font(Font.FontFamily.HELVETICA, 9), bgColor, Element.ALIGN_CENTER);
            } else {
                ajouterCelluleTableau(table, "N/A", FONT_CELL_NORMAL, bgColor, Element.ALIGN_CENTER);
                ajouterCelluleTableau(table, "N/A", FONT_CELL_NORMAL, bgColor, Element.ALIGN_CENTER);
                ajouterCelluleTableau(table, "N/A", FONT_CELL_NORMAL, bgColor, Element.ALIGN_CENTER);
            }
        }

        document.add(table);
    }

    // Méthodes utilitaires
    private static void ajouterLigneInfo(PdfPTable table, String label, String value) {
        PdfPCell cellLabel = new PdfPCell(new Phrase(label, FONT_LABEL));
        cellLabel.setBorder(Rectangle.NO_BORDER);
        cellLabel.setPadding(5);

        PdfPCell cellValue = new PdfPCell(new Phrase(value, FONT_VALUE));
        cellValue.setBorder(Rectangle.NO_BORDER);
        cellValue.setPadding(5);

        table.addCell(cellLabel);
        table.addCell(cellValue);
    }

    private static void ajouterCelluleStat(PdfPTable table, String titre, String valeur, BaseColor couleur) {
        PdfPCell cell = new PdfPCell();
        cell.setBorder(Rectangle.BOX);
        cell.setBorderColor(couleur);
        cell.setBorderWidth(2);
        cell.setPadding(10);
        cell.setHorizontalAlignment(Element.ALIGN_CENTER);

        cell.addElement(new Paragraph(titre, new Font(Font.FontFamily.HELVETICA, 10, Font.NORMAL, COULEUR_GRIS_FONCE)));
        cell.addElement(new Paragraph(valeur, new Font(Font.FontFamily.HELVETICA, 14, Font.BOLD, couleur)));

        table.addCell(cell);
    }

    private static void ajouterCelluleTableau(PdfPTable table, String texte, Font font, BaseColor bgColor, int alignement) {
        PdfPCell cell = new PdfPCell(new Phrase(texte, font));
        cell.setBackgroundColor(bgColor);
        cell.setHorizontalAlignment(alignement);
        cell.setPadding(8);
        cell.setBorder(Rectangle.NO_BORDER);
        table.addCell(cell);
    }

    private static void ajouterPiedDePageRecu(Document document) throws DocumentException {
        document.add(new Paragraph("\n"));
        LineSeparator line = new LineSeparator();
        line.setLineColor(COULEUR_GRIS_FONCE);
        document.add(new Chunk(line));

        Paragraph footer = new Paragraph("\nCe reçu fait foi de paiement - PropertyManager © 2024", FONT_FOOTER);
        footer.setAlignment(Element.ALIGN_CENTER);
        document.add(footer);
    }

    private static void ajouterPiedDePageRapport(Document document) throws DocumentException {
        document.add(new Paragraph("\n"));
        Paragraph footer = new Paragraph("Rapport généré automatiquement - PropertyManager © 2024", FONT_FOOTER);
        footer.setAlignment(Element.ALIGN_CENTER);
        document.add(footer);
    }

    public static byte[] genererRecuLocation(Location location) throws Exception {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        Document document = new Document(PageSize.A4);
        PdfWriter.getInstance(document, baos);
        document.open();

        // En-tête
        Paragraph titre = new Paragraph("CONTRAT / REÇU DE LOCATION", FONT_TITRE_PRINCIPAL);
        titre.setAlignment(Element.ALIGN_CENTER);
        titre.setSpacingAfter(20);
        document.add(titre);

        // Infos du locataire
        Paragraph sousTitreLoc = new Paragraph("Informations du Locataire", FONT_SOUS_TITRE);
        sousTitreLoc.setSpacingAfter(10);
        document.add(sousTitreLoc);

        PdfPTable tableLoc = new PdfPTable(2);
        tableLoc.setWidthPercentage(100);
        tableLoc.setSpacingAfter(15);
        ajouterLigneInfo(tableLoc, "Nom complet", location.getLocataire().getNomComplet());
        ajouterLigneInfo(tableLoc, "Téléphone", location.getLocataire().getTelephone());
        ajouterLigneInfo(tableLoc, "Email", location.getLocataire().getEmail());
        document.add(tableLoc);

        // Infos de l’unité
        Paragraph sousTitreUnite = new Paragraph("Détails de l'Unité Louée", FONT_SOUS_TITRE);
        sousTitreUnite.setSpacingAfter(10);
        document.add(sousTitreUnite);

        PdfPTable tableUnite = new PdfPTable(2);
        tableUnite.setWidthPercentage(100);
        tableUnite.setSpacingAfter(15);
        ajouterLigneInfo(tableUnite, "Numéro unité", location.getUnite().getNumero());
        ajouterLigneInfo(tableUnite, "Immeuble", location.getUnite().getImmeuble().getNom());
        ajouterLigneInfo(tableUnite, "Loyer mensuel", FORMAT_MONTANT.format(location.getUnite().getLoyerMensuel()) + " FCFA");
        document.add(tableUnite);

        // Infos de la période
        Paragraph sousTitrePeriode = new Paragraph("Période de Location", FONT_SOUS_TITRE);
        sousTitrePeriode.setSpacingAfter(10);
        document.add(sousTitrePeriode);

        PdfPTable tablePeriode = new PdfPTable(2);
        tablePeriode.setWidthPercentage(100);
        tablePeriode.setSpacingAfter(15);
        ajouterLigneInfo(tablePeriode, "Date Début", FORMAT_DATE.format(location.getDateDebut()));
        ajouterLigneInfo(tablePeriode, "Date Fin", FORMAT_DATE.format(location.getDateFin()));
        document.add(tablePeriode);

        // Statut
        String statut = location.getDateFin().before(new Date()) ? "Expirée" : "Active";
        Paragraph statutParag = new Paragraph("Statut de la location : " + statut,
                new Font(Font.FontFamily.HELVETICA, 12, Font.BOLD, statut.equals("Active") ? COULEUR_ACCENT : COULEUR_ALERTE));
        statutParag.setSpacingBefore(20);
        statutParag.setAlignment(Element.ALIGN_CENTER);
        document.add(statutParag);

        // Pied de page
        ajouterPiedDePageRapport(document);

        document.close();
        return baos.toByteArray();
    }

    public static byte[] genererRapportLocations(List<Location> locations) throws Exception {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        Document document = new Document(PageSize.A4.rotate());
        PdfWriter.getInstance(document, baos);
        document.open();

        // Titre
        Paragraph titre = new Paragraph("RAPPORT GLOBAL DES LOCATIONS", FONT_TITRE_PRINCIPAL);
        titre.setAlignment(Element.ALIGN_CENTER);
        titre.setSpacingAfter(20);
        document.add(titre);

        // Tableau des locations
        PdfPTable table = new PdfPTable(7); // ex: ID, Locataire, Unité, Immeuble, Date début, Date fin, Statut
        table.setWidthPercentage(100);
        table.setWidths(new int[]{1, 3, 2, 2, 2, 2, 2});

        // En-têtes
        String[] headers = {"ID", "Locataire", "Unité", "Immeuble", "Date Début", "Date Fin", "Statut"};
        for (String header : headers) {
            PdfPCell cell = new PdfPCell(new Phrase(header, FONT_HEADER_TABLE));
            cell.setBackgroundColor(COULEUR_PRIMAIRE);
            cell.setHorizontalAlignment(Element.ALIGN_CENTER);
            cell.setPadding(10);
            cell.setBorder(Rectangle.NO_BORDER);
            table.addCell(cell);
        }

        // Contenu
        for (int i = 0; i < locations.size(); i++) {
            Location loc = locations.get(i);
            BaseColor bg = (i % 2 == 0) ? BaseColor.WHITE : COULEUR_GRIS_CLAIR;

            ajouterCelluleTableau(table, String.valueOf(loc.getId()), FONT_CELL_BOLD, bg, Element.ALIGN_CENTER);
            ajouterCelluleTableau(table, loc.getLocataire().getNomComplet(), FONT_CELL_NORMAL, bg, Element.ALIGN_LEFT);
            ajouterCelluleTableau(table, loc.getUnite().getNumero(), FONT_CELL_NORMAL, bg, Element.ALIGN_CENTER);
            ajouterCelluleTableau(table, loc.getUnite().getImmeuble().getNom(), FONT_CELL_NORMAL, bg, Element.ALIGN_CENTER);
            ajouterCelluleTableau(table, FORMAT_DATE.format(loc.getDateDebut()), FONT_CELL_NORMAL, bg, Element.ALIGN_CENTER);
            ajouterCelluleTableau(table, FORMAT_DATE.format(loc.getDateFin()), FONT_CELL_NORMAL, bg, Element.ALIGN_CENTER);

            // statut en fonction de la date
            String statut = loc.getDateFin().before(new Date()) ? "Expirée" : "Active";
            ajouterCelluleTableau(table, statut, FONT_CELL_NORMAL, bg, Element.ALIGN_CENTER);
        }

        document.add(table);

        ajouterPiedDePageRapport(document);
        document.close();
        return baos.toByteArray();
    }

}