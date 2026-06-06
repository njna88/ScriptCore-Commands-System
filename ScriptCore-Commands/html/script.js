window.addEventListener("message", function(event) {
    const data = event.data;

    if (data.action === "announce") {
        const container = document.getElementById("announce-container");
        const title = document.getElementById("title");
        const message = document.getElementById("message");
        const progress = document.getElementById("progress");

        title.innerText = data.title;
        message.innerText = data.message;
        
        // Nulstil progress bar
        progress.style.transition = "none";
        progress.style.width = "100%";

        // Vis container
        container.classList.add("visible");

        // Start animation efter et kort øjeblik
        setTimeout(() => {
            progress.style.transition = `width ${data.duration}ms linear`;
            progress.style.width = "0%";
        }, 100);

        // Skjul igen
        setTimeout(() => {
            container.classList.remove("visible");
        }, data.duration);
    }
});