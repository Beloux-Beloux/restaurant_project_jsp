package com.restaurant.model;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class Reservation {

    private String idreserv;
    private String idtable;
    private LocalDateTime dateDeReserv; // date à laquelle la réservation est faite
    private LocalDateTime dateReserve;  // date/heure pour laquelle la table est réservée
    private String nomcli;

    public Reservation() {}

    public Reservation(String idreserv, String idtable, LocalDateTime dateDeReserv,
                        LocalDateTime dateReserve, String nomcli) {
        this.idreserv = idreserv;
        this.idtable = idtable;
        this.dateDeReserv = dateDeReserv;
        this.dateReserve = dateReserve;
        this.nomcli = nomcli;
    }

    public String getIdreserv() { return idreserv; }
    public void setIdreserv(String idreserv) { this.idreserv = idreserv; }

    public String getIdtable() { return idtable; }
    public void setIdtable(String idtable) { this.idtable = idtable; }

    public LocalDateTime getDateDeReserv() { return dateDeReserv; }
    public void setDateDeReserv(LocalDateTime dateDeReserv) { this.dateDeReserv = dateDeReserv; }

    public LocalDateTime getDateReserve() { return dateReserve; }
    public void setDateReserve(LocalDateTime dateReserve) { this.dateReserve = dateReserve; }

    public String getNomcli() { return nomcli; }
    public void setNomcli(String nomcli) { this.nomcli = nomcli; }

    /** Utilisés dans les JSP : fmt:formatDate ne fonctionne pas avec LocalDateTime. */
    public String getDateReserveAffichage() {
        return dateReserve != null ? dateReserve.format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm")) : "";
    }

    public String getDateDeReservAffichage() {
        return dateDeReserv != null ? dateDeReserv.format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm")) : "";
    }
}
