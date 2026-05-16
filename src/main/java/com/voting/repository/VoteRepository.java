package com.voting.repository;

import com.voting.entity.Vote;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Repository for Vote entity operations.
 */
@Repository
public interface VoteRepository extends JpaRepository<Vote, Long> {

    boolean existsByVoterIdAndElectionId(Long voterId, Long electionId);

    long countByElectionId(Long electionId);

    long countByCandidateId(Long candidateId);

    @Query("SELECT v.candidate.id, v.candidate.name, v.candidate.party, COUNT(v) " +
           "FROM Vote v WHERE v.election.id = :electionId " +
           "GROUP BY v.candidate.id, v.candidate.name, v.candidate.party " +
           "ORDER BY COUNT(v) DESC")
    List<Object[]> getResultsByElection(@Param("electionId") Long electionId);
}
