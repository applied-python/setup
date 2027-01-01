/* ============================================================
   professional-analytics.js
   - OS picker: guesses the reader's OS, lets them change it,
     remembers the choice, and hides other OS instructions.
   - Network animation pause/play.
   - Setup progress checkboxes on the home page, with Clear all.
   ============================================================ */

/* === Operating system === */

const AP_OS_KEY = "professional-analytics:os";
const AP_OS_LABELS = { windows: "Windows", mac: "macOS", linux: "Linux" };

function apGuessOs() {
    const platform = (
        navigator.userAgentData?.platform ||
        navigator.platform ||
        navigator.userAgent ||
        ""
    ).toLowerCase();

    if (platform.includes("win")) return "windows";
    if (platform.includes("mac") || platform.includes("iphone") ||
        platform.includes("ipad")) return "mac";
    if (platform.includes("linux") || platform.includes("x11") ||
        platform.includes("cros")) return "linux";
    return "windows";
}

function apGetOs() {
    try {
        const saved = localStorage.getItem(AP_OS_KEY);
        if (saved in AP_OS_LABELS) return saved;
    } catch {
        // Storage unavailable: fall back to the guess.
    }
    return apGuessOs();
}

function apSetOs(os, remember) {
    document.documentElement.dataset.apOs = os;

    if (remember) {
        try {
            localStorage.setItem(AP_OS_KEY, os);
        } catch {
            // Storage unavailable: the choice applies to this page only.
        }
    }

    document.querySelectorAll(".ap-os-choices button").forEach((button) => {
        button.setAttribute("aria-pressed", String(button.dataset.os === os));
    });
}

// Apply immediately so other-OS content is hidden as early as possible.
apSetOs(apGetOs(), false);

function apBuildPicker(picker) {
    picker.replaceChildren();

    const label = document.createElement("span");
    label.textContent = "Instructions for";
    label.id = "ap-os-label";

    const group = document.createElement("span");
    group.className = "ap-os-choices";
    group.setAttribute("role", "group");
    group.setAttribute("aria-labelledby", "ap-os-label");

    Object.entries(AP_OS_LABELS).forEach(([os, name]) => {
        const button = document.createElement("button");
        button.type = "button";
        button.dataset.os = os;
        button.textContent = name;
        button.addEventListener("click", () => apSetOs(os, true));
        group.append(button);
    });

    picker.append(label, group);
}

function initializeOsPicker() {
    const article = document.querySelector("article") || document.querySelector("main");
    if (!article) return;

    let picker = article.querySelector(".ap-os-picker");

    // Step pages: add a picker when the page has OS-specific content.
    if (!picker && article.querySelector(".ap-os")) {
        picker = document.createElement("div");
        picker.className = "ap-os-picker";

        const step = article.querySelector(".ap-step");
        const bar = document.createElement("div");
        bar.className = "ap-pagebar";

        if (step) {
            step.replaceWith(bar);
            bar.append(step);
        } else {
            article.querySelector("h1")?.before(bar);
        }
        bar.append(picker);
    }

    if (!picker || picker.dataset.initialized) return;

    apBuildPicker(picker);
    picker.dataset.initialized = "true";
    apSetOs(document.documentElement.dataset.apOs, false);
}

/* === Network animation === */

function initializeAnimation() {
    const svg = document.querySelector(".ap-network");
    const button = document.querySelector(".ap-animation-toggle");

    if (!svg || !button || button.dataset.initialized) return;

    // WHY: Respect the user's system accessibility preference.
    if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
        svg.classList.add("ap-paused");
    }

    function updateButton() {
        const paused = svg.classList.contains("ap-paused");
        button.textContent = paused ? "Play animation" : "Pause animation";
        button.setAttribute("aria-pressed", String(paused));
    }

    button.addEventListener("click", () => {
        svg.classList.toggle("ap-paused");
        // Reduced-motion CSS pauses by default; an explicit Play overrides it.
        svg.querySelectorAll(".ap-pulses path").forEach((path) => {
            path.style.animationPlayState =
                svg.classList.contains("ap-paused") ? "paused" : "running";
        });
        updateButton();
    });

    button.dataset.initialized = "true";
    updateButton();
    button.hidden = false;
}

/* === Setup progress === */

function initializeSetupProgress() {
    const container = document.querySelector(".ap-setup-progress");

    if (!container || container.dataset.initialized) return;

    const steps = [...container.querySelectorAll("ol > li")];
    const summary = container.querySelector(".ap-progress-summary");
    const counter = container.querySelector(".ap-progress-count");
    const progress = container.querySelector("progress");
    const clearButton = container.querySelector(".ap-progress-clear");

    // WHY: Each site and list keeps its own progress (same origin on GitHub Pages).
    const storageKey = `professional-analytics:${container.dataset.progressKey || "setup"}:progress`;

    let saved = {};

    try {
        saved = JSON.parse(localStorage.getItem(storageKey)) || {};
    } catch {
        // Progress remains usable without browser storage.
    }

    const checkboxes = steps.map((step, index) => {
        const checkbox = document.createElement("input");

        checkbox.type = "checkbox";
        checkbox.className = "ap-step-checkbox";
        checkbox.checked = saved[index] === true;
        checkbox.setAttribute("aria-label", `Mark step ${index + 1} complete`);

        step.append(checkbox);
        checkbox.addEventListener("change", updateProgress);

        return checkbox;
    });

    function updateProgress() {
        const state = {};
        let completed = 0;

        checkboxes.forEach((checkbox, index) => {
            state[index] = checkbox.checked;
            steps[index].classList.toggle("ap-complete", checkbox.checked);
            if (checkbox.checked) completed++;
        });

        counter.textContent = `${completed}/${steps.length}`;
        progress.max = steps.length;
        progress.value = completed;

        container.classList.toggle("ap-all-complete", completed === steps.length);
        if (clearButton) clearButton.disabled = completed === 0;

        try {
            localStorage.setItem(storageKey, JSON.stringify(state));
        } catch {
            // Storage may be unavailable.
        }
    }

    // WHY: Start over, for example on a new computer. Asks first to prevent accidents.
    clearButton?.addEventListener("click", () => {
        if (!checkboxes.some((checkbox) => checkbox.checked)) return;
        if (!window.confirm("Clear all check marks?")) return;
        checkboxes.forEach((checkbox) => {
            checkbox.checked = false;
        });
        updateProgress();
    });



    container.dataset.initialized = "true";
    summary.hidden = false;
    updateProgress();
}

/* === Startup: Zensical navigation and ordinary page loads === */

function initializeAppliedPython() {
    initializeOsPicker();
    initializeAnimation();
    initializeSetupProgress();
}

if (typeof document$ !== "undefined") {
    document$.subscribe(initializeAppliedPython);
} else if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", initializeAppliedPython);
} else {
    initializeAppliedPython();
}
