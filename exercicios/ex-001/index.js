// ==========================================================================
// Ficha 1 - O Servidor do Polidesportivo
// Experimentem: npm run dev e abram http://localhost:3000
// ==========================================================================

const express = require("express");

const app = express();
const PORT = 3000;

app.get("/", (req, res) => {
    res.send("Bem-vindos ao Polidesportivo do Bairro!");
});

app.get("/horario", (req, res) => {
    res.send("Aberto todos os dias, das 8h às 23h.");
});

app.get("/campos", (req, res) => {
    res.send("Relvado sintético, Futsal e Areia.");
});

app.get("/api/campos", (req, res) => {
    res.json([
        "Relvado sintético",
        "Futsal",
        "Areia"
    ]);
});

app.listen(PORT, () => {
    console.log(`Polidesportivo a funcionar na porta ${PORT}`);
});