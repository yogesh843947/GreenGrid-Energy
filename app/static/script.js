async function loadDashboard() {
    try {
        const summaryResponse = await fetch("/api/summary");
        const facilitiesResponse = await fetch("/api/facilities");
        const healthResponse = await fetch("/health");

        if (!summaryResponse.ok ||
            !facilitiesResponse.ok ||
            !healthResponse.ok) {
            throw new Error("Application API unavailable");
        }

        const summary = await summaryResponse.json();
        const facilities = await facilitiesResponse.json();
        const health = await healthResponse.json();

        document.getElementById("totalFacilities").textContent =
            summary.total_facilities;

        document.getElementById("totalGeneration").textContent =
            summary.total_generation + " kW";

        document.getElementById("offlineFacilities").textContent =
            summary.offline_facilities;

        document.getElementById("healthStatus").textContent =
            health.status;

        const container = document.getElementById("facilities");
        container.replaceChildren();

        facilities.forEach(facility => {
            const card = document.createElement("div");
            card.className = "facility";

            const title = document.createElement("h3");
            title.textContent = facility.name;

            const generation = document.createElement("p");
            generation.textContent =
                `Generation: ${facility.generation} kW`;

            const target = document.createElement("p");
            target.textContent =
                `Target: ${facility.target} kW`;

            const status = document.createElement("span");
            status.className = "status";

            if (["Operational", "Warning", "Offline"]
                .includes(facility.status)) {
                status.classList.add(facility.status);
            }

            status.textContent = facility.status;

            card.append(title, generation, target, status);
            container.appendChild(card);
        });

    } catch (error) {
        console.error("Dashboard error:", error);

        document.getElementById("healthStatus").textContent =
            "Unhealthy";

        document.getElementById("totalFacilities").textContent = "N/A";
        document.getElementById("totalGeneration").textContent = "N/A";
        document.getElementById("offlineFacilities").textContent = "N/A";
        document.getElementById("facilities").replaceChildren();
    }
}

loadDashboard();

setInterval(loadDashboard, 10000);