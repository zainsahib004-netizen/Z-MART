// Product Data - Add as many as you want here!
const products = [
    { id: 1, name: "Premium Watch", price: 2500, category: "Accessories", img: "https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=300" },
    { id: 2, name: "Wireless Buds", price: 4000, category: "Electronics", img: "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=300" },
    { id: 3, name: "Casual Shoes", price: 3200, category: "Fashion", img: "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=300" }
];

const phone = "923001234567"; // CHANGE TO YOUR NUMBER

function displayProducts(items) {
    const grid = document.getElementById('productGrid');
    grid.innerHTML = items.map(p => `
        <div class="product-card">
            <img src="${p.img}" alt="${p.name}">
            <h3>${p.name}</h3>
            <p class="price">Rs. ${p.price}</p>
            <a href="https://wa.me/${phone}?text=Order:%20${p.name}%20(Rs.${p.price})" class="buy-btn">Order via WhatsApp</a>
        </div>
    `).join('');
}

// Search Functionality
document.getElementById('searchInput').addEventListener('input', (e) => {
    const term = e.target.value.toLowerCase();
    const filtered = products.filter(p => p.name.toLowerCase().includes(term));
    displayProducts(filtered);
});

// Initial Load
displayProducts(products);
