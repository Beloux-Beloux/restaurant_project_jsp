package com.restaurant.util;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/**
 * Générateur d'IDs auto-incrémentés.
 * Format : Préfixe (T/P/C/R) + numéro à 3 chiffres (T001, P042, C999, R010).
 * Utilise les séquences PostgreSQL.
 */
public class IdGenerator {

    public static String nextTableId() throws SQLException {
        return nextId("seq_table", "T");
    }

    public static String nextMenuId() throws SQLException {
        return nextId("seq_menu", "P");
    }

    public static String nextCommandeId() throws SQLException {
        return nextId("seq_commande", "C");
    }

    public static String nextReservationId() throws SQLException {
        return nextId("seq_reservation", "R");
    }

    private static String nextId(String sequenceName, String prefix) throws SQLException {
        String sql = "SELECT nextval(?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, sequenceName);
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                int num = rs.getInt(1);
                return prefix + String.format("%03d", num);
            }
        }
    }
}