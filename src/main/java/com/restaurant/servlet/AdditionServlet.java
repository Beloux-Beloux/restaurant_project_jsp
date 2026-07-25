package com.restaurant.servlet;

import com.restaurant.dao.CommandeDAO;
import com.restaurant.model.Commande;
import com.restaurant.model.LigneCommande;
import com.restaurant.util.MontantFormatter;

import com.itextpdf.kernel.colors.ColorConstants;
import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfWriter;
import com.itextpdf.layout.Document;
import com.itextpdf.layout.element.Cell;
import com.itextpdf.layout.element.Paragraph;
import com.itextpdf.layout.element.Table;
import com.itextpdf.layout.properties.TextAlignment;
import com.itextpdf.layout.properties.UnitValue;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/addition")
public class AdditionServlet extends HttpServlet {

    private final CommandeDAO commandeDAO = new CommandeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String idcom = req.getParameter("idcom");

        Commande commande;
        try {
            commande = commandeDAO.findByIdWithLignes(idcom);
        } catch (SQLException e) {
            throw new ServletException("Erreur d'accès à la base de données", e);
        }

        if (commande == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Commande introuvable : " + idcom);
            return;
        }

        resp.setContentType("application/pdf");
        resp.setHeader("Content-Disposition", "inline; filename=addition_" + idcom + ".pdf");

        try (PdfWriter writer = new PdfWriter(resp.getOutputStream());
             PdfDocument pdfDoc = new PdfDocument(writer);
             Document document = new Document(pdfDoc)) {

            // Titre du restaurant
            document.add(new Paragraph("NOM DU RESTAURANT")
                    .setBold()
                    .setFontSize(16)
                    .setTextAlignment(TextAlignment.CENTER));

            document.add(new Paragraph("Code Commande : " + commande.getIdcom()));
            document.add(new Paragraph("Nom du Client : " + commande.getNomcli()));

            if ("SUR_TABLE".equals(commande.getTypecom()) && commande.getIdtable() != null) {
                document.add(new Paragraph("Table : " + commande.getIdtable()));
            } else {
                document.add(new Paragraph("Commande à emporter"));
            }

            document.add(new Paragraph("Votre facture en détail")
                    .setBold()
                    .setMarginTop(10));

            // Tableau détaillé
            Table table = new Table(UnitValue.createPercentArray(new float[]{4, 2, 1, 2}))
                    .useAllAvailableWidth();

            table.addHeaderCell(headerCell("Menu"));
            table.addHeaderCell(headerCell("PU (Ar)"));
            table.addHeaderCell(headerCell("Unité"));
            table.addHeaderCell(headerCell("Total (Ar)"));

            for (LigneCommande ligne : commande.getLignes()) {
                table.addCell(new Cell().add(new Paragraph(ligne.getNomplat())));
                table.addCell(new Cell().add(new Paragraph(MontantFormatter.format(ligne.getPu())))
                        .setTextAlignment(TextAlignment.RIGHT));
                table.addCell(new Cell().add(new Paragraph(String.valueOf(ligne.getQuantite())))
                        .setTextAlignment(TextAlignment.CENTER));
                table.addCell(new Cell().add(new Paragraph(MontantFormatter.format(ligne.getSousTotal())))
                        .setTextAlignment(TextAlignment.RIGHT));
            }

            document.add(table);

            document.add(new Paragraph("TOTAL : " + MontantFormatter.format(commande.getTotal()) + " Ariary")
                    .setBold()
                    .setFontSize(13)
                    .setTextAlignment(TextAlignment.RIGHT)
                    .setMarginTop(10));
        }
    }

    private Cell headerCell(String text) {
        return new Cell()
                .add(new Paragraph(text).setBold())
                .setBackgroundColor(ColorConstants.LIGHT_GRAY);
    }
}
