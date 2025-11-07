#  Mart: Stock Efficiency

Ce modèle évalue la performance logistique et la rotation des stocks par magasin et catégorie.

##  Objectif
Analyser la corrélation entre le stock disponible et les ventes pour identifier 
les produits à forte rotation et les zones de surstockage.

##  Sources
- `int_local_bike_database__inventory`
- `int_local_bike_database__sales`

##  Indicateurs clés
| Indicateur | Description |
|-------------|-------------|
| `total_stock` | Quantité totale en stock |
| `total_sold` | Quantité totale vendue |
| `stock_turnover_ratio` | Ratio de rotation (ventes / stock) |

##  Dimensions
- `store_id`
- `store_city`
- `category_name`

##  Usage
Permet à l’équipe des opérations de suivre la disponibilité produit et d’optimiser les réassorts.
