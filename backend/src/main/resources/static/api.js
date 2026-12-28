// Κοινή συνάρτηση για όλες τις σελίδες: ζητάει δεδομένα από το API
async function getJson(url) {
    const response = await fetch(url);
    if (!response.ok) {
        throw new Error(url + " -> " + response.status);
    }
    return response.json();
}
