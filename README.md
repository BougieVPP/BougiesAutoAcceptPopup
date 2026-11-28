# Bougie's Auto Accept Popup

**Skip Auction House purchase confirmation popups in World of Warcraft: Forever.**

[English](#english) | [Français](#français)

## English

Tired of clicking **Buy Now** or confirming every bid at the Auction House? This addon confirms those purchases for you. You still choose the item, quantity and price and start the purchase yourself.

### 1. Start using it

The addon is **disabled by default** on first installation.

1. Type `/baap on` in the in-game chat and press Enter.
2. Open the Auction House and select an item to buy.
3. Hold **Alt** while clicking **Buy** or placing a bid. Keep Alt held until the confirmation window closes.
4. The addon automatically confirms the purchase when its safety checks allow it.

That's it! ALT is the default safety key. If you don't hold it, you can still confirm the purchase manually as usual.

### 2. Make it work the way you want

Type any of these commands in the in-game chat.

| Command | What it does |
| --- | --- |
| `/baap` | Check whether the addon is enabled and see your settings. |
| `/baap on` | Turn on automatic confirmation. |
| `/baap off` | Turn off automatic confirmation. |
| `/baap alt` | Use Alt as your safety key (default). |
| `/baap ctrl` | Use Ctrl instead of Alt. |
| `/baap shift` | Use Shift instead of Alt. |
| `/baap none` | Confirm purchases without holding a key, for this session only. |
| `/baap limit 10` | Require manual confirmation for purchases over 10 gold. |
| `/baap limit off` | Remove the spending limit. |

> **Want to buy without holding a key?** Type `/baap on`, then `/baap none`. Be careful: eligible purchases can now be confirmed immediately. The normal safety key returns after logging out, reloading or turning the addon off.

The price limit is optional and disabled by default. You can replace `10` with any positive whole number of gold. It applies to each purchase, not your total spending. Your enabled/disabled setting, chosen safety key and price limit are saved between sessions.

### 3. Why did a confirmation window stay open?

- Check `/baap` to make sure the addon is enabled (`ENABLED`).
- Hold the selected safety key until the purchase is confirmed, or select `/baap none` for this session.
- If you set a price limit, check the total cost. If the price is above the limit or cannot be verified, confirm manually.
- If the price of a commodity (such as ore or ammunition) increases before confirmation, the addon leaves the decision to you.

The addon also leaves selling confirmations and unrelated popups untouched. Some purchases may still require manual confirmation, for example during combat or when the game blocks automatic confirmation.

Still having trouble? Type `/baap debug on`, reproduce the problem and include the chat messages in a [GitHub issue](https://github.com/BougieVPP/BougiesAutoAcceptPopup/issues). Type `/baap debug off` afterwards.

---

## Français

Marre de cliquer sur **Acheter maintenant** ou de confirmer chaque enchère à l'hôtel des ventes ? Cet addon le fait à votre place. Vous choisissez toujours l'objet, la quantité et le prix, puis vous lancez vous-même l'achat.

### 1. Commencer à l'utiliser

L'addon est **désactivé par défaut** lors de la première installation.

1. Tapez `/baap on` dans le chat du jeu, puis appuyez sur Entrée.
2. Ouvrez l'hôtel des ventes et choisissez un objet à acheter.
3. Maintenez **Alt** enfoncée en cliquant sur **Acheter** ou en plaçant une enchère. Gardez Alt enfoncée jusqu'à la fermeture de la fenêtre de confirmation.
4. L'addon confirme automatiquement l'achat si les conditions de sécurité sont réunies.

C'est tout ! Alt est la touche de sécurité par défaut. Si vous ne la maintenez pas, vous pouvez toujours confirmer l'achat manuellement, comme d'habitude.

### 2. Personnaliser l'utilisation

Tapez les commandes suivantes directement dans le chat du jeu.

| Commande | À quoi ça sert ? |
| --- | --- |
| `/baap` | Vérifier si l'addon est activé et afficher les réglages. |
| `/baap on` | Activer la confirmation automatique. |
| `/baap off` | Désactiver la confirmation automatique. |
| `/baap alt` | Utiliser la touche Alt (par défaut). |
| `/baap ctrl` | Utiliser la touche Ctrl à la place d'Alt. |
| `/baap maj` | Utiliser la touche Maj à la place d'Alt (`/baap shift` fonctionne aussi). |
| `/baap none` | Confirmer sans maintenir de touche, pour cette session uniquement. |
| `/baap limit 10` | Demander une confirmation manuelle pour les achats de plus de 10 pièces d'or. |
| `/baap limit off` | Supprimer le plafond de prix. |

> **Vous voulez acheter sans maintenir de touche ?** Tapez `/baap on`, puis `/baap none`. Attention : les achats éligibles peuvent alors être confirmés immédiatement. Votre touche de sécurité habituelle revient après une déconnexion, un `/reload` ou la désactivation de l'addon.

Le plafond de prix est facultatif et désactivé par défaut. Vous pouvez remplacer `10` par le nombre entier positif de pièces d'or de votre choix. Il s'applique à chaque achat, pas à l'ensemble de vos dépenses. L'état de l'addon, votre touche de sécurité habituelle et votre plafond sont sauvegardés entre les sessions.

### 3. Pourquoi la fenêtre de confirmation reste-t-elle ouverte ?

- Tapez `/baap` et vérifiez que l'addon est bien activé (`ENABLED`).
- Maintenez la touche de sécurité choisie jusqu'à la confirmation de l'achat, ou utilisez `/baap none` pour cette session.
- Si vous avez défini un plafond, vérifiez le prix total. Si le montant dépasse le plafond ou ne peut pas être vérifié, confirmez manuellement.
- Si le prix d'une marchandise vendue par quantité (minerai, munitions, etc.) augmente avant la confirmation, l'addon vous laisse décider.

L'addon ne confirme pas les mises en vente ni les autres fenêtres du jeu. Certains achats peuvent encore nécessiter une confirmation manuelle, notamment en combat ou lorsque le jeu bloque la confirmation automatique.

Le problème persiste ? Tapez `/baap debug on`, reproduisez le problème et joignez les messages affichés dans le chat à un [ticket GitHub](https://github.com/BougieVPP/BougiesAutoAcceptPopup/issues). Tapez ensuite `/baap debug off`.
