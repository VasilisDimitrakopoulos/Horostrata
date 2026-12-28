package gr.horostrata.backend.song;

import gr.horostrata.backend.dance.Dance;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;

@Entity
public class Song {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String title;

    private String artist;

    @Column(nullable = false) // μόνο το όνομα του αρχείου, η μουσική μένει στον φάκελο music
    private String fileName;

    @ManyToOne // πολλά τραγούδια σε έναν χορό
    @JoinColumn(name = "dance_id", nullable = false)
    private Dance dance;

    protected Song() { }

    public Long getId() { return id; }
    public String getTitle() { return title; }
    public String getArtist() { return artist; }
    public String getFileName() { return fileName; }
}
