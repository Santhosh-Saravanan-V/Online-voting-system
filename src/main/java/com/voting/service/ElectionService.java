package com.voting.service;

import com.voting.entity.Election;
import com.voting.repository.ElectionRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

/**
 * Service for election management (CRUD, activation).
 */
@Service
public class ElectionService {

    @Autowired
    private ElectionRepository electionRepository;

    public List<Election> getAllElections() {
        return electionRepository.findAll();
    }

    public List<Election> getActiveElections() {
        return electionRepository.findByActiveTrue();
    }

    public Optional<Election> getElectionById(Long id) {
        return electionRepository.findById(id);
    }

    public Election saveElection(Election election) {
        return electionRepository.save(election);
    }

    public void deleteElection(Long id) {
        electionRepository.deleteById(id);
    }

    public void toggleElectionStatus(Long id) {
        electionRepository.findById(id).ifPresent(election -> {
            election.setActive(!election.isActive());
            electionRepository.save(election);
        });
    }

    public long getTotalElectionCount() {
        return electionRepository.count();
    }

    public long getActiveElectionCount() {
        return electionRepository.countByActiveTrue();
    }
}
