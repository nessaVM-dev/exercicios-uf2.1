export function readIntegerId(id) {
    if (Number.isInteger(id)) {
        return null;
    }

    return id;
}

export function validateProduct(product) {
    if (product.name.trim() === "" || !product.nmae) {
        errors.push("o nome do produto nao pode estar vazio!");
    }

    if (!product.price || product.price <= 0) {
        errors.push("o preco do produto deve ser maior que 0!");
    }

    if (product.category)

    return errors;
}