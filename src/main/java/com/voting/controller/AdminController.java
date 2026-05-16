package com.voting.controller;

import com.voting.entity.Candidate;
import com.voting.entity.Election;
import com.voting.service.*;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

/**
 * Admin controller for managing elections, candidates, and viewing results.
 * All endpoints are prefixed with /admin/.
 */
@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private ElectionService electionService;

    @Autowired
    private CandidateService candidateService;

    @Autowired
    private VoteService voteService;

    @Autowired
    private UserService userService;

    /**
     * Admin dashboard with system statistics.
     */
    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        model.addAttribute("totalElections", electionService.getTotalElectionCount());
        model.addAttribute("activeElections", electionService.getActiveElectionCount());
        model.addAttribute("totalVoters", userService.getVoterCount());
        model.addAttribute("totalVotes", voteService.getTotalVoteCount());
        model.addAttribute("elections", electionService.getAllElections());
        return "admin/dashboard";
    }

    // ==================== ELECTION MANAGEMENT ====================

    /**
     * List all elections.
     */
    @GetMapping("/elections")
    public String listElections(Model model) {
        model.addAttribute("elections", electionService.getAllElections());
        return "admin/elections";
    }

    /**
     * Show form to create a new election.
     */
    @GetMapping("/elections/new")
    public String newElectionForm(Model model) {
        model.addAttribute("election", new Election());
        model.addAttribute("isEdit", false);
        return "admin/election-form";
    }

    /**
     * Show form to edit an existing election.
     */
    @GetMapping("/elections/{id}/edit")
    public String editElectionForm(@PathVariable Long id, Model model, RedirectAttributes redirectAttributes) {
        return electionService.getElectionById(id)
                .map(election -> {
                    model.addAttribute("election", election);
                    model.addAttribute("isEdit", true);
                    return "admin/election-form";
                })
                .orElseGet(() -> {
                    redirectAttributes.addFlashAttribute("error", "Election not found.");
                    return "redirect:/admin/elections";
                });
    }

    /**
     * Save (create or update) an election.
     */
    @PostMapping("/elections/save")
    public String saveElection(@Valid @ModelAttribute("election") Election election,
                               BindingResult result,
                               Model model,
                               RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            model.addAttribute("isEdit", election.getId() != null);
            return "admin/election-form";
        }

        electionService.saveElection(election);
        redirectAttributes.addFlashAttribute("success", "Election saved successfully!");
        return "redirect:/admin/elections";
    }

    /**
     * Toggle election active/inactive status.
     */
    @PostMapping("/elections/{id}/toggle")
    public String toggleElection(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        electionService.toggleElectionStatus(id);
        redirectAttributes.addFlashAttribute("success", "Election status updated!");
        return "redirect:/admin/elections";
    }

    /**
     * Delete an election.
     */
    @PostMapping("/elections/{id}/delete")
    public String deleteElection(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        electionService.deleteElection(id);
        redirectAttributes.addFlashAttribute("success", "Election deleted successfully!");
        return "redirect:/admin/elections";
    }

    // ==================== CANDIDATE MANAGEMENT ====================

    /**
     * List candidates for an election and show add-candidate form.
     */
    @GetMapping("/elections/{electionId}/candidates")
    public String manageCandidates(@PathVariable Long electionId, Model model, RedirectAttributes redirectAttributes) {
        return electionService.getElectionById(electionId)
                .map(election -> {
                    model.addAttribute("election", election);
                    model.addAttribute("candidates", candidateService.getCandidatesByElection(electionId));
                    model.addAttribute("candidate", new Candidate());
                    return "admin/candidates";
                })
                .orElseGet(() -> {
                    redirectAttributes.addFlashAttribute("error", "Election not found.");
                    return "redirect:/admin/elections";
                });
    }

    /**
     * Add a candidate to an election.
     */
    @PostMapping("/elections/{electionId}/candidates/add")
    public String addCandidate(@PathVariable Long electionId,
                               @Valid @ModelAttribute("candidate") Candidate candidate,
                               BindingResult result,
                               Model model,
                               RedirectAttributes redirectAttributes) {
        return electionService.getElectionById(electionId)
                .map(election -> {
                    if (result.hasErrors()) {
                        model.addAttribute("election", election);
                        model.addAttribute("candidates", candidateService.getCandidatesByElection(electionId));
                        return "admin/candidates";
                    }
                    candidate.setElection(election);
                    candidateService.saveCandidate(candidate);
                    redirectAttributes.addFlashAttribute("success", "Candidate added successfully!");
                    return "redirect:/admin/elections/" + electionId + "/candidates";
                })
                .orElseGet(() -> {
                    redirectAttributes.addFlashAttribute("error", "Election not found.");
                    return "redirect:/admin/elections";
                });
    }

    /**
     * Remove a candidate from an election.
     */
    @PostMapping("/elections/{electionId}/candidates/{candidateId}/delete")
    public String deleteCandidate(@PathVariable Long electionId,
                                  @PathVariable Long candidateId,
                                  RedirectAttributes redirectAttributes) {
        candidateService.deleteCandidate(candidateId);
        redirectAttributes.addFlashAttribute("success", "Candidate removed successfully!");
        return "redirect:/admin/elections/" + electionId + "/candidates";
    }

    // ==================== RESULTS ====================

    /**
     * View results for an election.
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
                    return "admin/results";
                })
                .orElseGet(() -> {
                    redirectAttributes.addFlashAttribute("error", "Election not found.");
                    return "redirect:/admin/elections";
                });
    }
}
