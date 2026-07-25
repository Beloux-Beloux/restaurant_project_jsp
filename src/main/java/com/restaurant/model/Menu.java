package com.restaurant.model;

public class Menu {

    private String idplat;
    private String nomplat;
    private int pu; // prix unitaire

    public Menu() {}

    public Menu(String idplat, String nomplat, int pu) {
        this.idplat = idplat;
        this.nomplat = nomplat;
        this.pu = pu;
    }

    public String getIdplat() { return idplat; }
    public void setIdplat(String idplat) { this.idplat = idplat; }

    public String getNomplat() { return nomplat; }
    public void setNomplat(String nomplat) { this.nomplat = nomplat; }

    public int getPu() { return pu; }
    public void setPu(int pu) { this.pu = pu; }
}
