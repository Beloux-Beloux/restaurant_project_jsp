package com.restaurant.util;

import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;
import java.util.Locale;

/**
 * Formate les montants avec un point comme séparateur de milliers,
 * conformément à l'exemple d'addition du sujet ("22.285", "1.500", "10.000").
 */
public class MontantFormatter {

    private static final DecimalFormat FORMAT;

    static {
        DecimalFormatSymbols symbols = new DecimalFormatSymbols(Locale.US);
        symbols.setGroupingSeparator('.');
        FORMAT = new DecimalFormat("#,###", symbols);
    }

    public static String format(long montant) {
        return FORMAT.format(montant);
    }
}
