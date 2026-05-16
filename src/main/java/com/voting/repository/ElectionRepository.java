package com.voting.repository;

import com.voting.entity.Election;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Repository for Election entity operations.
 */
@Repository
public interface ElectionRepository extends JpaRepository<Election, Long> {

    List<Election> findByActiveTrue();

    long countByActiveTrue();
}
