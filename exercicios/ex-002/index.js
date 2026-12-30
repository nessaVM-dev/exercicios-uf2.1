// ==========================================================================
// Ficha 2 - O Barco entre Ilhas
// Experimentem: npm install, npm run dev e abram http://localhost:3000
// ==========================================================================

const express = require("express");

const app = express();

// --------------------------------------------------------------------------
// Os dados: as viagens de hoje, a partir da Praia (não mudem estes valores)
// --------------------------------------------------------------------------

const viagens = [
  { id: 1, destino: "Fogo", hora: "08:00", preco: 3500, lugares: 12 },
  { id: 2, destino: "Brava", hora: "09:30", preco: 4200, lugares: 0 },
  { id: 3, destino: "Maio", hora: "10:00", preco: 2500, lugares: 30 },
  { id: 4, destino: "Fogo", hora: "15:00", preco: 3500, lugares: 3 },
  { id: 5, destino: "Boa Vista", hora: "18:00", preco: 5000, lugares: 20 },
];

app.get("/", (req, res) => {
  res.send("Barco entre Ilhas: a API está a funcionar.");
});

// Escrevam aqui as vossas rotas.

app.listen(3000, () => {
  console.log("Barco entre Ilhas a funcionar na porta 3000");
});

app.get("/api/viagens", (req, res) => {
  const destino = req.query.destino;

  const viagensDisponiveis = [];
  let totalLugares = 0;

  if (destino) {
    let existeDestino = false;

    for (const viagem of viagens) {
      if (viagem.destino === destino) {
        existeDestino = true;
        break;
      }
    }

    if (!existeDestino) {
      return res.status(404).json({
        erro: `Não há viagens para ${destino}`
      });
    }
  }

  for (const viagem of viagens) {
    if (viagem.lugares > 0 && (!destino || viagem.destino === destino)) {
      viagensDisponiveis.push(viagem);
      totalLugares += viagem.lugares;
    }
  }

  res.json({
    viagens: viagensDisponiveis,
    totalViagens: viagensDisponiveis.length,
    totalLugares: totalLugares
  });
});

app.get("/api/viagens/:id", (req, res) => {
  const id = Number(req.params.id);

  if (!Number.isInteger(id)) {
    return res.status(400).json({
      erro: "O ID deve ser um número inteiro."
    });
  }

  let viagemEncontrada = null;

  for (const viagem of viagens) {
    if (viagem.id === id) {
      viagemEncontrada = viagem;
      break;
    }
  }

  if (viagemEncontrada === null) {
    return res.status(404).json({
      erro: "Viagem não encontrada."
    });
  }

  res.json(viagemEncontrada);
});

app.get("/api/resumo", (req, res) => {
  let totalViagens = 0;
  let viagensEsgotadas = 0;
  let totalLugares = 0;
  let viagemMaisBarata = null;

  for (const viagem of viagens) {
    totalViagens++;

    if (viagem.lugares === 0) {
      viagensEsgotadas++;
    } else {
      totalLugares += viagem.lugares;

      if (viagemMaisBarata === null || viagem.preco < viagemMaisBarata.preco) {
        viagemMaisBarata = viagem;
      }
    }
  }

  let maisBarata = null;

  if (viagemMaisBarata !== null) {
    maisBarata = `${viagemMaisBarata.destino},` + `${viagemMaisBarata.hora},` + `${viagemMaisBarata.preco} CVE`;
  }

  res.json({
    totalViagens,
    viagensEsgotadas,
    totalLugares,
    viagemMaisBarata: maisBarata
  });
});