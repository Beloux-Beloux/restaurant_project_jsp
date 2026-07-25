package com.restaurant.dao;

import com.restaurant.model.Menu;
import com.restaurant.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class MenuDAO {

    public List<Menu> findAll() throws SQLException {
        String sql = "SELECT idplat, nomplat, pu FROM menu ORDER BY nomplat";
        List<Menu> result = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                result.add(map(rs));
            }
        }
        return result;
    }

    /**
     * Recherche de plats par nom, avec LIKE %...% (insensible à la casse via ILIKE en PostgreSQL).
     * Correspond à l'exigence "Recherche de menu ... en utilisant LIKE %...%" du sujet.
     */
    public List<Menu> searchByName(String keyword) throws SQLException {
        String sql = "SELECT idplat, nomplat, pu FROM menu WHERE nomplat ILIKE ? ORDER BY nomplat";
        List<Menu> result = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + keyword + "%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    result.add(map(rs));
                }
            }
        }
        return result;
    }

    public Menu findById(String idplat) throws SQLException {
        String sql = "SELECT idplat, nomplat, pu FROM menu WHERE idplat = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, idplat);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? map(rs) : null;
            }
        }
    }

    public void create(Menu m) throws SQLException {
        String sql = "INSERT INTO menu (idplat, nomplat, pu) VALUES (?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, m.getIdplat());
            ps.setString(2, m.getNomplat());
            ps.setInt(3, m.getPu());
            ps.executeUpdate();
        }
    }

    public void update(Menu m) throws SQLException {
        String sql = "UPDATE menu SET nomplat = ?, pu = ? WHERE idplat = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, m.getNomplat());
            ps.setInt(2, m.getPu());
            ps.setString(3, m.getIdplat());
            ps.executeUpdate();
        }
    }

    public void delete(String idplat) throws SQLException {
        String sql = "DELETE FROM menu WHERE idplat = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, idplat);
            ps.executeUpdate();
        }
    }

    /**
     * Top 10 des plats les plus vendus, basé sur les quantités dans ligne_commande.
     * Utilisé pour l'exigence "Liste des 10 plats les plus vendus" du sujet.
     */
    public List<Object[]> findTop10Vendus() throws SQLException {
        String sql = """
            SELECT m.idplat, m.nomplat, SUM(lc.quantite) AS total_vendu
            FROM ligne_commande lc
            JOIN menu m ON m.idplat = lc.idplat
            GROUP BY m.idplat, m.nomplat
            ORDER BY total_vendu DESC
            LIMIT 10
            """;
        List<Object[]> result = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                result.add(new Object[]{
                        rs.getString("idplat"),
                        rs.getString("nomplat"),
                        rs.getInt("total_vendu")
                });
            }
        }
        return result;
    }

    private Menu map(ResultSet rs) throws SQLException {
        return new Menu(
                rs.getString("idplat"),
                rs.getString("nomplat"),
                rs.getInt("pu")
        );
    }
}
