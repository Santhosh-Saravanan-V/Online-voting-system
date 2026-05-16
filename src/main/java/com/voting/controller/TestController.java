package com.voting.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Temporary test controller to verify the app is running.
 * DELETE this file after confirming the app works.
 */
@RestController
public class TestController {

    @GetMapping("/test")
    public String test() {
        return "App is running! Spring Boot + MySQL connected successfully.";
    }
}
