package com.restaurant.util;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;

import java.sql.Connection;
import java.sql.SQLException;

/**
 * Gestionnaire de pool de connexions via HikariCP.
 * Performant, fiable et utilisé en production.
 */
public class DBConnection {

    private static final String DEFAULT_URL = "jdbc:postgresql://localhost:5432/restaurant_db";
    private static final String DEFAULT_USER = "postgres";
    private static final String DEFAULT_PASSWORD = "postgres";

    private static final HikariDataSource dataSource;

    static {
        try {
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("Driver PostgreSQL introuvable dans le classpath", e);
        }

        HikariConfig config = new HikariConfig();
        config.setJdbcUrl(System.getenv().getOrDefault("DB_URL", DEFAULT_URL));
        config.setUsername(System.getenv().getOrDefault("DB_USER", DEFAULT_USER));
        config.setPassword(System.getenv().getOrDefault("DB_PASSWORD", DEFAULT_PASSWORD));

        // Pool optimisé
        config.setMaximumPoolSize(15);
        config.setMinimumIdle(3);
        config.setIdleTimeout(30000);
        config.setConnectionTimeout(5000);
        config.setMaxLifetime(600000);
        config.setAutoCommit(true);

        // Validation des connexions
        config.setConnectionTestQuery("SELECT 1");
        config.setValidationTimeout(3000);

        // Noms des pool pour le logging
        config.setPoolName("RestaurantPool");

        dataSource = new HikariDataSource(config);
    }

    public static Connection getConnection() throws SQLException {
        return dataSource.getConnection();
    }

    public static void shutdown() {
        if (dataSource != null && !dataSource.isClosed()) {
            dataSource.close();
        }
    }
}