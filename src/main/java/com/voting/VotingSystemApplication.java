package com.voting;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;

/**
 * Main application class for the Online Voting System.
 * Extends SpringBootServletInitializer for WAR deployment with JSP support.
 */
@SpringBootApplication
public class VotingSystemApplication extends SpringBootServletInitializer {

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder application) {
        return application.sources(VotingSystemApplication.class);
    }

    public static void main(String[] args) {
        SpringApplication.run(VotingSystemApplication.class, args);
    }
}
