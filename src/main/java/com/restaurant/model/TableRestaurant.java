package com.restaurant.model;

/**
 * Correspond à TABLE(idtable, designation, occupation) du sujet.
 * Renommée TableRestaurant car TABLE est un mot réservé SQL/Java gênant.
 */
public class TableRestaurant {

    private String idtable;
    private String designation;
    private boolean occupation; // true = occupée, false = libre

    public TableRestaurant() {}

    public TableRestaurant(String idtable, String designation, boolean occupation) {
        this.idtable = idtable;
        this.designation = designation;
        this.occupation = occupation;
    }

    public String getIdtable() { return idtable; }
    public void setIdtable(String idtable) { this.idtable = idtable; }

    public String getDesignation() { return designation; }
    public void setDesignation(String designation) { this.designation = designation; }

    public boolean isOccupation() { return occupation; }
    public void setOccupation(boolean occupation) { this.occupation = occupation; }
}
