package com.restaurant.dao;

import com.restaurant.model.TableRestaurant;
import com.restaurant.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class TableDAO {

    public List<TableRestaurant> findAll() throws SQLException {
        String sql = "SELECT idtable, designation, occupation FROM table_restaurant ORDER BY idtable";
        List<TableRestaurant> result = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                result.add(map(rs));
            }
        }
        return result;
    }

    public TableRestaurant findById(String idtable) throws SQLException {
        String sql = "SELECT idtable, designation, occupation FROM table_restaurant WHERE idtable = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, idtable);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? map(rs) : null;
            }
        }
    }

    public void create(TableRestaurant t) throws SQLException {
        String sql = "INSERT INTO table_restaurant (idtable, designation, occupation) VALUES (?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, t.getIdtable());
            ps.setString(2, t.getDesignation());
            ps.setBoolean(3, t.isOccupation());
            ps.executeUpdate();
        }
    }

    public void update(TableRestaurant t) throws SQLException {
        String sql = "UPDATE table_restaurant SET designation = ?, occupation = ? WHERE idtable = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, t.getDesignation());
            ps.setBoolean(2, t.isOccupation());
            ps.setString(3, t.getIdtable());
            ps.executeUpdate();
        }
    }

    public void delete(String idtable) throws SQLException {
        String sql = "DELETE FROM table_restaurant WHERE idtable = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, idtable);
            ps.executeUpdate();
        }
    }

    /** Libère une table (occupation = false), utilisé quand une addition est payée. */
    public void liberer(String idtable) throws SQLException {
        String sql = "UPDATE table_restaurant SET occupation = FALSE WHERE idtable = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, idtable);
            ps.executeUpdate();
        }
    }

    private TableRestaurant map(ResultSet rs) throws SQLException {
        return new TableRestaurant(
                rs.getString("idtable"),
                rs.getString("designation"),
                rs.getBoolean("occupation")
        );
    }
}
