/**
 * Online Voting System — Client-side JavaScript
 * Vote confirmation, form validation, animated counters
 */

document.addEventListener('DOMContentLoaded', function () {

    // ==================== CANDIDATE SELECTION ====================
    initCandidateSelection();

    // ==================== VOTE CONFIRMATION MODAL ====================
    initVoteConfirmation();

    // ==================== ANIMATED COUNTERS ====================
    initAnimatedCounters();

    // ==================== RESULT BARS ANIMATION ====================
    initResultBars();

    // ==================== AUTO-DISMISS ALERTS ====================
    initAlertDismiss();
});

/**
 * Handle candidate card selection on the ballot page.
 */
function initCandidateSelection() {
    const candidateCards = document.querySelectorAll('.candidate-card');
    candidateCards.forEach(card => {
        card.addEventListener('click', function () {
            const radio = this.querySelector('input[type="radio"]');
            if (radio) {
                radio.checked = true;
                // Remove selected from all
                candidateCards.forEach(c => c.classList.remove('selected'));
                // Add selected to clicked card
                this.classList.add('selected');
                // Enable submit button
                const submitBtn = document.getElementById('vote-submit-btn');
                if (submitBtn) {
                    submitBtn.disabled = false;
                    submitBtn.classList.remove('btn-outline');
                    submitBtn.classList.add('btn-success');
                }
            }
        });
    });
}

/**
 * Show confirmation modal before casting vote.
 */
function initVoteConfirmation() {
    const voteForm = document.getElementById('vote-form');
    const modal = document.getElementById('vote-modal');
    const confirmBtn = document.getElementById('modal-confirm-btn');
    const cancelBtn = document.getElementById('modal-cancel-btn');

    if (voteForm && modal) {
        voteForm.addEventListener('submit', function (e) {
            e.preventDefault();
            // Get selected candidate name for display
            const selectedCard = document.querySelector('.candidate-card.selected');
            if (selectedCard) {
                const candidateName = selectedCard.querySelector('h4').textContent;
                const partyName = selectedCard.querySelector('.party').textContent;
                const modalText = document.getElementById('modal-candidate-info');
                if (modalText) {
                    modalText.innerHTML = '<strong>' + candidateName + '</strong> (' + partyName + ')';
                }
            }
            modal.classList.add('active');
        });

        if (confirmBtn) {
            confirmBtn.addEventListener('click', function () {
                modal.classList.remove('active');
                voteForm.submit();
            });
        }

        if (cancelBtn) {
            cancelBtn.addEventListener('click', function () {
                modal.classList.remove('active');
            });
        }

        // Close modal on overlay click
        modal.addEventListener('click', function (e) {
            if (e.target === modal) {
                modal.classList.remove('active');
            }
        });
    }
}

/**
 * Animate stat counters from 0 to their target value.
 */
function initAnimatedCounters() {
    const counters = document.querySelectorAll('.stat-counter');
    counters.forEach(counter => {
        const target = parseInt(counter.getAttribute('data-target'), 10);
        if (isNaN(target)) return;

        const duration = 1500; // ms
        const start = 0;
        const startTime = performance.now();

        function update(currentTime) {
            const elapsed = currentTime - startTime;
            const progress = Math.min(elapsed / duration, 1);
            // Ease out cubic
            const easeOut = 1 - Math.pow(1 - progress, 3);
            counter.textContent = Math.floor(easeOut * target);
            if (progress < 1) {
                requestAnimationFrame(update);
            } else {
                counter.textContent = target;
            }
        }

        requestAnimationFrame(update);
    });
}

/**
 * Animate result bars to their widths after a slight delay.
 */
function initResultBars() {
    const bars = document.querySelectorAll('.result-bar');
    bars.forEach((bar, index) => {
        const targetWidth = bar.getAttribute('data-width');
        if (targetWidth) {
            bar.style.width = '0%';
            setTimeout(() => {
                bar.style.width = targetWidth + '%';
            }, 200 + index * 150);
        }
    });
}

/**
 * Auto-dismiss success alerts after 5 seconds.
 */
function initAlertDismiss() {
    const alerts = document.querySelectorAll('.alert-success, .alert-info');
    alerts.forEach(alert => {
        setTimeout(() => {
            alert.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
            alert.style.opacity = '0';
            alert.style.transform = 'translateY(-10px)';
            setTimeout(() => alert.remove(), 500);
        }, 5000);
    });
}

/**
 * Delete confirmation for admin actions.
 */
function confirmDelete(formId, itemName) {
    if (confirm('Are you sure you want to delete "' + itemName + '"? This action cannot be undone.')) {
        document.getElementById(formId).submit();
    }
}
