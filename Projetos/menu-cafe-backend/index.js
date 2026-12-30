import express from "express";
import { getProducts, getProductByID } from "./data/menu.js";
import { readIntegerId, validateProduct } from "./utils/input-validator.js";

const app = express();
app.use(express.json());

app.get("/", (req, res) => {
    res.send("Bem-vindo ao nosso Cafe!");
});

app.get("/produtos", (req, res) => {
    const products = getProducts()
    res.send({ products });
});

app.get("/produtos/:id", (req, res) => {
    const id = readIntegerId(req.params.id);

    if (!id) {
        res.status(400).send({ error: "ID invalido!"});
        return; // <--- Adiciona o return para parar a execução
    }

    const product = getProductByID(id); 
    

    if (!product || product === "-1") {
        res.status(404).send({ error: "Produto nao encontrado"});
        return;
    }

    res.status(200).send({ product });
});

// POST: https://localhost:8080/produtos
app.post("/produtos", (req, res) => {
    const newProduct = req.body;
    /*
        newProduct = {
          "name": "Bolo de bolacha",
          "category": "Sobremesa",
          "price": 2.95,
          "description": "Delicioso bolo de bolacha."
          ...
        }
    */ 

        const errors = validateProduct(newProduct);

        if (errors.length > 0) {
            res.status(400).send({ errors });
            return;
        }

    const products = getProducts();
    products.push(newProduct)
    res.json({ products });
    
});

app.listen(8080, () => {
    console.log("Servidor a funcionar na porta 8080");
});
