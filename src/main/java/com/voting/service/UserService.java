package com.voting.service;

import com.voting.entity.User;
import com.voting.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

/**
 * Service for user registration and management.
 */
@Service
public class UserService {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    /**
     * Register a new voter account.
     * @return error message or null on success
     */
    public String registerVoter(User user) {
        // Check if username already exists
        if (userRepository.existsByUsername(user.getUsername())) {
            return "Username already exists. Please choose a different one.";
        }

        // Check if email already exists
        if (userRepository.existsByEmail(user.getEmail())) {
            return "Email is already registered. Please use a different email.";
        }

        // Check password confirmation
        if (user.getConfirmPassword() != null && !user.getPassword().equals(user.getConfirmPassword())) {
            return "Passwords do not match.";
        }

        // Encode password and set role
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        user.setRole("VOTER");
        user.setEnabled(true);

        userRepository.save(user);
        return null; // success
    }

    public User findByUsername(String username) {
        return userRepository.findByUsername(username).orElse(null);
    }

    public long getVoterCount() {
        return userRepository.countByRole("VOTER");
    }

    public long getTotalUserCount() {
        return userRepository.count();
    }
}
