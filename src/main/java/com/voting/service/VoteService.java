package com.voting.service;

import com.voting.entity.*;
import com.voting.repository.VoteRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * Service for vote casting and result computation.
 */
@Service
public class VoteService {

    @Autowired
    private VoteRepository voteRepository;

    /**
     * Check if a voter has already voted in a specific election.
     */
    public boolean hasVoted(Long voterId, Long electionId) {
        return voteRepository.existsByVoterIdAndElectionId(voterId, electionId);
    }

    /**
     * Cast a vote. Returns error message or null on success.
     */
    @Transactional
    public String castVote(User voter, Candidate candidate, Election election) {
        // Verify election is active and within voting window
        if (!election.isVotingOpen()) {
            return "This election is not currently open for voting.";
        }

        // Verify voter hasn't already voted in this election
        if (hasVoted(voter.getId(), election.getId())) {
            return "You have already cast your vote in this election.";
        }

        // Cast the vote
        Vote vote = new Vote(voter, candidate, election);
        voteRepository.save(vote);
        return null; // success
    }

    /**
     * Get election results: list of [candidateId, candidateName, party, voteCount].
     */
    public List<Object[]> getElectionResults(Long electionId) {
        return voteRepository.getResultsByElection(electionId);
    }

    /**
     * Get total votes cast in an election.
     */
    public long getTotalVotesByElection(Long electionId) {
        return voteRepository.countByElectionId(electionId);
    }

    /**
     * Get total votes across all elections.
     */
    public long getTotalVoteCount() {
        return voteRepository.count();
    }
}
