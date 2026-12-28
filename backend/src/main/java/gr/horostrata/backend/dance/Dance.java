package gr.horostrata.backend.dance;

import java.util.HashSet;
import java.util.Set;

import gr.horostrata.backend.region.Region;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.JoinTable;
import jakarta.persistence.ManyToMany;

@Entity
public class Dance {
    
    @Id                      
    @GeneratedValue(strategy = GenerationType.IDENTITY) // το id το δίνει η βάση
    private Long id;
    
    @Column(nullable = false) // υποχρεωτικό πεδίο
    private String name;

    private String rhythm;
    private String description;
    private String youtubeId; // π.χ. το ΧΧΧ από το youtube.com/watch?v=ΧΧΧ

    @ManyToMany
    @JoinTable(
    name = "dance_region",
    joinColumns = @JoinColumn(name = "dance_id"),
    inverseJoinColumns = @JoinColumn(name = "region_id")
    )
        private Set<Region> regions = new HashSet<>();

    protected Dance() {}

    public Dance(String name) {
        this.name = name;
    }

    public Long getId() { return id; }
    public String getName() { return name; }
    public String getRhythm() { return rhythm; }
    public String getDescription() { return description; }
    public String getYoutubeId() { return youtubeId; }
    public Set<Region> getRegions() { return regions; }
}
