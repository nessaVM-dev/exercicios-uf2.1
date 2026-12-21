// Lista de produtos
const products = [
    {
        id: 1,
        name: "Café",
        description: "Expresso Pequeno",
        price: 50,
        status: "true",
        category: "Drinks"
    },
    {
        id: 2,
        name: "Cappuccino",
        description: "Expresso com leite",
        price: 50,
        status: "true",
        category: "Drinks",
    },
    {
        id: 3,
        name: "Chá",
        description: "Chá Verde",
        price: 80,
        status: "true",
        category: "Drinks"
    },
    {
        id: 4,
        name: "Croissant",
        description: "Croissant de chocolate",
        price: 100,
        status: "true",
        category: "Pastries"
    },
    {
        id: 5,
        name: "Sanduiche",
        description: "Sanduiche de presunto e queijo",
        price: 120,
        status: "true",
        category: "Food",
    },
];

export function getProducts() {
    return products;
}

export function getProductByID(id) {
    return products.find((p) => p.id === id) || "-1";
}