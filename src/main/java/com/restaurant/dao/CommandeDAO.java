package com.restaurant.dao;

import com.restaurant.model.Commande;
import com.restaurant.model.LigneCommande;
import com.restaurant.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class CommandeDAO {

    /**
     * Exception métier levée quand on tente de prendre une table déjà occupée,
     * ou une table couverte par une réservation active au moment présent.
     * Correspond aux règles :
     * "Une table prise ne peut pas être prise par une autre personne mais
     * peut être libérée si l'addition est payée" et
     * "Une table réservée à l'avance ne peut pas être prise par d'autres
     * clients pendant l'heure de réservation."
     */
    public static class TableOccupeeException extends Exception {
        public TableOccupeeException(String message) { super(message); }
    }

    /** Crée une commande (en-tête + lignes) de façon transactionnelle. */
    public void create(Commande c) throws SQLException, TableOccupeeException {
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            if ("SUR_TABLE".equals(c.getTypecom())) {
                // Vérifie que la table n'est pas déjà occupée
                String checkSql = "SELECT occupation FROM table_restaurant WHERE idtable = ? FOR UPDATE";
                try (PreparedStatement ps = conn.prepareStatement(checkSql)) {
                    ps.setString(1, c.getIdtable());
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            throw new SQLException("Table introuvable : " + c.getIdtable());
                        }
                        if (rs.getBoolean("occupation")) {
                            conn.rollback();
                            throw new TableOccupeeException(
                                    "La table " + c.getIdtable() + " est déjà occupée.");
                        }
                    }
                }

                // Vérifie qu'aucune réservation active ne couvre l'instant présent pour cette table
                String reservSql = """
                    SELECT 1 FROM reserver
                    WHERE idtable = ?
                    AND date_reserve <= ?
                    AND (date_reserve + (? * INTERVAL '1 hour')) > ?
                    """;
                try (PreparedStatement ps = conn.prepareStatement(reservSql)) {
                    LocalDateTime maintenant = LocalDateTime.now();
                    ps.setString(1, c.getIdtable());
                    ps.setTimestamp(2, Timestamp.valueOf(maintenant));
                    ps.setInt(3, ReservationDAO.DUREE_RESERVATION_HEURES);
                    ps.setTimestamp(4, Timestamp.valueOf(maintenant));

                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            conn.rollback();
                            throw new TableOccupeeException(
                                    "La table " + c.getIdtable() + " est réservée pour ce créneau horaire.");
                        }
                    }
                }

                // Marque la table occupée
                String occSql = "UPDATE table_restaurant SET occupation = TRUE WHERE idtable = ?";
                try (PreparedStatement ps = conn.prepareStatement(occSql)) {
                    ps.setString(1, c.getIdtable());
                    ps.executeUpdate();
                }
            }

            // Insère l'en-tête de commande
            String comSql = "INSERT INTO commande (idcom, nomcli, typecom, idtable, datecom) VALUES (?, ?, ?, ?, ?)";
            try (PreparedStatement ps = conn.prepareStatement(comSql)) {
                ps.setString(1, c.getIdcom());
                ps.setString(2, c.getNomcli());
                ps.setString(3, c.getTypecom());
                ps.setString(4, c.getIdtable());
                ps.setTimestamp(5, Timestamp.valueOf(c.getDatecom() != null ? c.getDatecom() : LocalDateTime.now()));
                ps.executeUpdate();
            }

            // Insère les lignes de commande
            String ligneSql = "INSERT INTO ligne_commande (idcom, idplat, quantite) VALUES (?, ?, ?)";
            try (PreparedStatement ps = conn.prepareStatement(ligneSql)) {
                for (LigneCommande l : c.getLignes()) {
                    ps.setString(1, c.getIdcom());
                    ps.setString(2, l.getIdplat());
                    ps.setInt(3, l.getQuantite());
                    ps.addBatch();
                }
                ps.executeBatch();
            }

            conn.commit();

        } catch (SQLException | TableOccupeeException e) {
            if (conn != null) conn.rollback();
            throw e;
        } finally {
            if (conn != null) {
                conn.setAutoCommit(true);
                conn.close();
            }
        }
    }

    /** Paiement de l'addition : libère la table associée (si sur place). */
    public void payerEtLibererTable(String idcom) throws SQLException {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = """
                UPDATE table_restaurant SET occupation = FALSE
                WHERE idtable = (SELECT idtable FROM commande WHERE idcom = ?)
                """;
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, idcom);
                ps.executeUpdate();
            }
        }
    }

    public List<Commande> findAll() throws SQLException {
        String sql = "SELECT idcom, nomcli, typecom, idtable, datecom FROM commande ORDER BY datecom DESC";
        List<Commande> result = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                result.add(mapHeader(rs));
            }
        }
        return result;
    }

    /** Récupère une commande complète avec ses lignes (pour affichage/addition). */
    public Commande findByIdWithLignes(String idcom) throws SQLException {
        Commande c;
        String sql = "SELECT idcom, nomcli, typecom, idtable, datecom FROM commande WHERE idcom = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, idcom);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                c = mapHeader(rs);
            }
        }

        String lignesSql = """
            SELECT lc.idcom, lc.idplat, m.nomplat, m.pu, lc.quantite
            FROM ligne_commande lc
            JOIN menu m ON m.idplat = lc.idplat
            WHERE lc.idcom = ?
            """;
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(lignesSql)) {

            ps.setString(1, idcom);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    c.getLignes().add(new LigneCommande(
                            rs.getString("idcom"),
                            rs.getString("idplat"),
                            rs.getString("nomplat"),
                            rs.getInt("pu"),
                            rs.getInt("quantite")
                    ));
                }
            }
        }
        return c;
    }

    public void delete(String idcom) throws SQLException {
        String sql = "DELETE FROM commande WHERE idcom = ?"; // ligne_commande supprimée en cascade
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, idcom);
            ps.executeUpdate();
        }
    }

    /**
     * Liste des clients passés pour une date donnée ou entre deux dates.
     * Si dateFin est null, filtre uniquement sur dateDebut (une seule journée).
     */
    public List<Commande> findByDateRange(LocalDateTime dateDebut, LocalDateTime dateFin) throws SQLException {
        String sql = "SELECT idcom, nomcli, typecom, idtable, datecom FROM commande " +
                     "WHERE datecom >= ? AND datecom <= ? ORDER BY datecom DESC";
        List<Commande> result = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setTimestamp(1, Timestamp.valueOf(dateDebut));
            ps.setTimestamp(2, Timestamp.valueOf(dateFin));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    result.add(mapHeader(rs));
                }
            }
        }
        return result;
    }

    /** Recette totale accumulée par le restaurant, toutes commandes confondues. */
    public long getRecetteTotale() throws SQLException {
        String sql = """
            SELECT COALESCE(SUM(lc.quantite * m.pu), 0) AS total
            FROM ligne_commande lc
            JOIN menu m ON m.idplat = lc.idplat
            """;
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            rs.next();
            return rs.getLong("total");
        }
    }

    /**
     * Recette groupée par mois sur les 6 derniers mois (pour l'histogramme).
     * Clé = "YYYY-MM", valeur = total en Ariary.
     */
    public Map<String, Long> getRecetteParMoisSur6Mois() throws SQLException {
        String sql = """
            SELECT TO_CHAR(c.datecom, 'YYYY-MM') AS mois, SUM(lc.quantite * m.pu) AS total
            FROM commande c
            JOIN ligne_commande lc ON lc.idcom = c.idcom
            JOIN menu m ON m.idplat = lc.idplat
            WHERE c.datecom >= NOW() - INTERVAL '6 months'
            GROUP BY mois
            ORDER BY mois
            """;
        Map<String, Long> result = new LinkedHashMap<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                result.put(rs.getString("mois"), rs.getLong("total"));
            }
        }
        return result;
    }

    private Commande mapHeader(ResultSet rs) throws SQLException {
        Timestamp ts = rs.getTimestamp("datecom");
        return new Commande(
                rs.getString("idcom"),
                rs.getString("nomcli"),
                rs.getString("typecom"),
                rs.getString("idtable"),
                ts != null ? ts.toLocalDateTime() : null
        );
    }
}
