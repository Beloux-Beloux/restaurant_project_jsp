package com.restaurant.model;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

/**
 * En-tête de commande.
 *
 * NB IMPORTANT (voir message d'explication) : le sujet indique que idplat
 * est un champ direct de COMMANDE, mais précise aussi "le client peut
 * commander plusieurs plats" et l'exemple d'addition montre plusieurs
 * lignes avec quantités. On sépare donc Commande (en-tête) et
 * LigneCommande (détail idplat + quantité) — sinon impossible de gérer
 * plusieurs plats avec quantités sur une seule commande.
 */
public class Commande {

    private String idcom;
    private String nomcli;
    private String typecom;   // "SUR_TABLE" ou "A_EMPORTER"
    private String idtable;   // null si typecom = A_EMPORTER
    private LocalDateTime datecom;
    private List<LigneCommande> lignes = new ArrayList<>();

    public Commande() {}

    public Commande(String idcom, String nomcli, String typecom, String idtable, LocalDateTime datecom) {
        this.idcom = idcom;
        this.nomcli = nomcli;
        this.typecom = typecom;
        this.idtable = idtable;
        this.datecom = datecom;
    }

    public String getIdcom() { return idcom; }
    public void setIdcom(String idcom) { this.idcom = idcom; }

    public String getNomcli() { return nomcli; }
    public void setNomcli(String nomcli) { this.nomcli = nomcli; }

    public String getTypecom() { return typecom; }
    public void setTypecom(String typecom) { this.typecom = typecom; }

    public String getIdtable() { return idtable; }
    public void setIdtable(String idtable) { this.idtable = idtable; }

    public LocalDateTime getDatecom() { return datecom; }
    public void setDatecom(LocalDateTime datecom) { this.datecom = datecom; }

    public List<LigneCommande> getLignes() { return lignes; }
    public void setLignes(List<LigneCommande> lignes) { this.lignes = lignes; }

    public int getTotal() {
        return lignes.stream().mapToInt(l -> l.getPu() * l.getQuantite()).sum();
    }

    /** Utilisé dans les JSP : fmt:formatDate ne fonctionne pas avec LocalDateTime. */
    public String getDatecomAffichage() {
        return datecom != null ? datecom.format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm")) : "";
    }
}
