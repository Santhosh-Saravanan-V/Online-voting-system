package com.voting.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;

/**
 * Candidate entity representing a candidate running in an election.
 */
@Entity
@Table(name = "candidates")
public class Candidate {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank(message = "Candidate name is required")
    @Column(nullable = false, length = 100)
    private String name;

    @NotBlank(message = "Party name is required")
    @Column(nullable = false, length = 100)
    private String party;

    @Column(columnDefinition = "TEXT")
    private String manifesto;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "election_id", nullable = false)
    private Election election;

    // Constructors
    public Candidate() {}

    public Candidate(String name, String party, String manifesto, Election election) {
        this.name = name;
        this.party = party;
        this.manifesto = manifesto;
        this.election = election;
    }

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getParty() { return party; }
    public void setParty(String party) { this.party = party; }

    public String getManifesto() { return manifesto; }
    public void setManifesto(String manifesto) { this.manifesto = manifesto; }

    public Election getElection() { return election; }
    public void setElection(Election election) { this.election = election; }
}
