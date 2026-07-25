package com.restaurant.model;

public class LigneCommande {

    private String idcom;
    private String idplat;
    private String nomplat; // dénormalisé pour affichage facile (addition, historique)
    private int pu;
    private int quantite;

    public LigneCommande() {}

    public LigneCommande(String idcom, String idplat, String nomplat, int pu, int quantite) {
        this.idcom = idcom;
        this.idplat = idplat;
        this.nomplat = nomplat;
        this.pu = pu;
        this.quantite = quantite;
    }

    public String getIdcom() { return idcom; }
    public void setIdcom(String idcom) { this.idcom = idcom; }

    public String getIdplat() { return idplat; }
    public void setIdplat(String idplat) { this.idplat = idplat; }

    public String getNomplat() { return nomplat; }
    public void setNomplat(String nomplat) { this.nomplat = nomplat; }

    public int getPu() { return pu; }
    public void setPu(int pu) { this.pu = pu; }

    public int getQuantite() { return quantite; }
    public void setQuantite(int quantite) { this.quantite = quantite; }

    public int getSousTotal() { return pu * quantite; }
}
