package gr.horostrata.backend.region;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;

@Entity                      // αυτή η κλάση είναι πίνακας
public class Region {

    @Id                      // primary key
    @GeneratedValue(strategy = GenerationType.IDENTITY) // το id το δίνει η βάση
    private Long id;

    @Column(nullable = false) // υποχρεωτικό πεδίο
    private String name;
    
    private String description;

    protected Region() { }     // τον χρειάζεται το Hibernate

    public Region(String name) {
        this.name = name;
    }

    public Long getId() { return id; }
    public String getName() { return name; }
    public String getDescription() { return description; }
}