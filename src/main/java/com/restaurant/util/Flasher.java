package com.restaurant.util;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

/**
 * Utilitaire de messages flash (notification temporaire).
 * Stocké en session, affiché une fois puis supprimé.
 */
public class Flasher {

    private static final String FLASH_KEY = "flash";

    public static void success(HttpServletRequest req, String message) {
        req.getSession().setAttribute(FLASH_KEY, new FlashMessage("success", message));
    }

    public static void error(HttpServletRequest req, String message) {
        req.getSession().setAttribute(FLASH_KEY, new FlashMessage("error", message));
    }

    public static void info(HttpServletRequest req, String message) {
        req.getSession().setAttribute(FLASH_KEY, new FlashMessage("info", message));
    }

    public static FlashMessage consume(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) return null;
        FlashMessage msg = (FlashMessage) session.getAttribute(FLASH_KEY);
        if (msg != null) {
            session.removeAttribute(FLASH_KEY);
        }
        return msg;
    }

    public static class FlashMessage {
        private final String type; // success, error, info
        private final String message;

        public FlashMessage(String type, String message) {
            this.type = type;
            this.message = message;
        }

        public String getType() { return type; }
        public String getMessage() { return message; }
    }
}