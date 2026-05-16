package com.voting.controller;

import com.voting.entity.Candidate;
import com.voting.entity.Election;
import com.voting.entity.User;
import com.voting.service.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

/**
 * Voter controller for viewing elections, casting votes, and checking results.
 * All endpoints are prefixed with /voter/.
 */
@Controller
@RequestMapping("/voter")
public class VoterController {

    @Autowired
    private ElectionService electionService;

    @Autowired
    private CandidateService candidateService;

    @Autowired
    private VoteService voteService;

    @Autowired
    private UserService userService;

    /**
     * Voter dashboard showing active elections.
     */
    @GetMapping("/dashboard")
    public String dashboard(Authentication authentication, Model model) {
        User voter = userService.findByUsername(authentication.getName());
        List<Election> activeElections = electionService.getActiveElections();

        // Mark which elections the voter has already voted in
        for (Election election : activeElections) {
            boolean hasVoted = voteService.hasVoted(voter.getId(), election.getId());
            model.addAttribute("hasVoted_" + election.getId(), hasVoted);
        }

        model.addAttribute("voter", voter);
        model.addAttribute("elections", activeElections);
        return "voter/dashboard";
    }

    /**
     * Display ballot page for an election.
     */
    @GetMapping("/elections/{id}/vote")
    public String showBallot(@PathVariable Long id,
                             Authentication authentication,
                             Model model,
                             RedirectAttributes redirectAttributes) {
        User voter = userService.findByUsername(authentication.getName());

        return electionService.getElectionById(id)
                .map(election -> {
                    // Check if already voted
                    if (voteService.hasVoted(voter.getId(), election.getId())) {
                        redirectAttributes.addFlashAttribute("info", "You have already voted in this election.");
                        return "redirect:/voter/elections/" + id + "/results";
                    }

                    // Check if election is open for voting
                    if (!election.isVotingOpen()) {
                        redirectAttributes.addFlashAttribute("error", "This election is not currently open for voting.");
                        return "redirect:/voter/dashboard";
                    }

                    List<Candidate> candidates = candidateService.getCandidatesByElection(id);
                    model.addAttribute("election", election);
                    model.addAttribute("candidates", candidates);
                    return "voter/vote";
                })
                .orElseGet(() -> {
                    redirectAttributes.addFlashAttribute("error", "Election not found.");
                    return "redirect:/voter/dashboard";
                });
    }

    /**
     * Cast a vote for a candidate.
     */
    @PostMapping("/elections/{electionId}/vote")
    public String castVote(@PathVariable Long electionId,
                           @RequestParam Long candidateId,
                           Authentication authentication,
                           RedirectAttributes redirectAttributes) {
        User voter = userService.findByUsername(authentication.getName());

        Election election = electionService.getElectionById(electionId).orElse(null);
        if (election == null) {
            redirectAttributes.addFlashAttribute("error", "Election not found.");
            return "redirect:/voter/dashboard";
        }

        Candidate candidate = candidateService.getCandidateById(candidateId).orElse(null);
        if (candidate == null) {
            redirectAttributes.addFlashAttribute("error", "Candidate not found.");
            return "redirect:/voter/elections/" + electionId + "/vote";
        }

        String error = voteService.castVote(voter, candidate, election);
        if (error != null) {
            redirectAttributes.addFlashAttribute("error", error);
            return "redirect:/voter/dashboard";
        }

        redirectAttributes.addFlashAttribute("success", "Your vote has been cast successfully! Thank you for participating.");
        return "redirect:/voter/elections/" + electionId + "/results";
    }

    /**
     * View election results.
     */
    @GetMapping("/elections/{id}/results")
    public String viewResults(@PathVariable Long id, Model model, RedirectAttributes redirectAttributes) {
        return electionService.getElectionById(id)
                .map(election -> {
                    List<Object[]> results = voteService.getElectionResults(id);
                    long totalVotes = voteService.getTotalVotesByElection(id);
                    model.addAttribute("election", election);
                    model.addAttribute("results", results);
                    model.addAttribute("totalVotes", totalVotes);
                    return "voter/results";
                })
                .orElseGet(() -> {
                    redirectAttributes.addFlashAttribute("error", "Election not found.");
                    return "redirect:/voter/dashboard";
                });
    }
}
