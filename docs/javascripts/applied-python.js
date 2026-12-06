/* ============================================================
   applied-python.js
   Shared animation controls for Applied Python documentation.
   ============================================================ */

function initializeAnimation() {
    const svg = document.querySelector(".ap-network");
    const button = document.querySelector(".ap-animation-toggle");

    if (!svg || !button || button.dataset.initialized) return;

    if (typeof svg.pauseAnimations !== "function") return;

    // WHY: Respect the user's system accessibility preference.
    const reducedMotion = window.matchMedia(
        "(prefers-reduced-motion: reduce)"
    );

    if (reducedMotion.matches) {
        svg.pauseAnimations();
    }

    function updateButton() {
        const paused = svg.animationsPaused();

        button.textContent = paused
            ? "▶ Play animation"
            : "⏸ Pause animation";

        svg.classList.toggle("ap-playing", !paused);
    }

    button.addEventListener("click", () => {
        if (svg.animationsPaused()) {
            svg.unpauseAnimations();
        } else {
            svg.pauseAnimations();
        }

        updateButton();
    });

    button.dataset.initialized = "true";
    updateButton();
    button.hidden = false;
}

// Support Zensical navigation and ordinary page loading.
if (typeof document$ !== "undefined") {
    document$.subscribe(initializeAnimation);
} else if (document.readyState === "loading") {
    document.addEventListener(
        "DOMContentLoaded",
        initializeAnimation
    );
} else {
    initializeAnimation();
}
