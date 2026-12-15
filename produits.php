<?php foreach ($produits as $produit): ?>
    <div class="item">
        <h4><?= htmlspecialchars($produit['nom']) ?></h4>
        <span><?= htmlspecialchars($produit['prix']) ?> €</span>
    </div>
<?php endforeach; ?>