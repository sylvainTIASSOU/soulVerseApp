# 🎨 Design de la Notification - Verset Quotidien

## 📱 Aperçu Visuel

```
╔══════════════════════════════════════════════╗
║  📖 Verset du Jour                      🔔   ║
║  ╭──────────────────────────────────────╮   ║
║  │                                      │   ║
║  │         [Grande Image]               │   ║
║  │      (Paysage spirituel)             │   ║
║  │                                      │   ║
║  ╰──────────────────────────────────────╯   ║
║                                              ║
║  "Car Dieu a tant aimé le monde qu'il a      ║
║   donné son Fils unique, afin que           ║
║   quiconque croit en lui ne périsse pas..."  ║
║                                              ║
║  Verset du jour                         📖   ║
║                                              ║
║  ┌─────────────────┐  ┌──────────────────┐ ║
║  │ 👁️ Lire le verset│  │  💙 Partager    │ ║
║  └─────────────────┘  └──────────────────┘ ║
╚══════════════════════════════════════════════╝
```

## 🎨 Détails du Design

### 1️⃣ Entête (Header)
- **Icône** : 📖 (Emoji Bible)
- **Titre** : "Verset du Jour"
- **Couleur** : Violet `#9D50DD`
- **Badge** : Compteur de notifications (1)

### 2️⃣ Image Principale
- **Format** : 16:9 ou carré
- **Style** : Coins arrondis (12dp)
- **Taille** : Pleine largeur, hauteur adaptative
- **Fallback** : Logo de l'app si pas d'image

### 3️⃣ Contenu
- **Texte** : Verset biblique complet
- **Police** : Système (lisible)
- **Couleur texte** : Blanc/Gris clair
- **Fond** : Sombre `#1A1A2E` avec transparence

### 4️⃣ Footer
- **Résumé** : "Verset du jour"
- **Icône** : 📖 (répétition pour cohérence)
- **Ticker** : "Nouveau verset disponible 🌟"

### 5️⃣ Boutons d'Action
#### Bouton Primaire
- Label : "👁️ Lire le verset"
- Couleur : Violet `#9D50DD`
- Largeur : ~50%
- Action : Navigation vers `/overview`

#### Bouton Secondaire
- Label : "💙 Partager"
- Couleur : Bleu `#4A90E2`
- Largeur : ~50%
- Action : Partage natif

## 🌟 Animations et Effets

### Apparition (Heads-Up)
1. **Slide from top** - Glisse depuis le haut
2. **Fade in** - Apparition progressive
3. **Vibration douce** - Pattern court
4. **Son** - Notification douce (si activé)
5. **LED** - Pulsation violette

### Interaction
- **Hover** : Légère mise en surbrillance
- **Tap** : Effet ripple sur les boutons
- **Dismiss** : Slide out à gauche/droite

## 📐 Spécifications Techniques

### Dimensions
- **Largeur** : 100% de l'écran - marges (16dp)
- **Hauteur min** : 128dp (collapsed)
- **Hauteur max** : 256dp (expanded)
- **Image** : 800x400px recommandé
- **Icône** : 48x48dp

### Bordures et Espacements
- **Corner radius** : 12dp
- **Padding intérieur** : 16dp
- **Espacement boutons** : 8dp
- **Marge écran** : 16dp

### Couleurs (Dark Mode)
```css
Primary:     #9D50DD  /* Violet */
Secondary:   #4A90E2  /* Bleu */
Background:  #1A1A2E  /* Sombre */
Surface:     #2A2A4E  /* Surface légère */
Text:        #FFFFFF  /* Blanc */
TextSec:     #B0B0B0  /* Gris clair */
```

## 💡 Cas d'Usage

### Avec Image
```
Notification avec grande image du verset
+ Citation complète
+ 2 boutons d'action
= Expérience immersive
```

### Sans Image
```
Notification texte étendu (BigText)
+ Citation complète (plus de lignes)
+ 2 boutons d'action
= Lecture optimisée
```

## 🔄 États de la Notification

### Normal (Collapsed)
- Titre + 2 lignes de texte
- Aperçu de l'image
- 2 boutons visibles

### Étendu (Expanded)
- Titre complet
- Image complète
- Texte complet (jusqu'à 7 lignes)
- 2 boutons visibles
- Footer avec résumé

### Lockscreen
- Affichage complet même écran verrouillé
- Swipe pour déverrouiller et ouvrir
- Actions accessibles

## ✨ Expérience Utilisateur

### 🎯 Objectifs
1. **Capture l'attention** - Heads-up visible immédiatement
2. **Lecture facile** - Texte clair, taille lisible
3. **Actions rapides** - 2 boutons accessibles
4. **Esthétique** - Design spirituel et moderne
5. **Non-intrusif** - Auto-dismiss après lecture

### 💝 Points Forts
- ✅ Visuellement attrayant
- ✅ Lecture sans ouvrir l'app
- ✅ Partage en un clic
- ✅ Cohérent avec la marque
- ✅ Accessible et moderne

### 🎨 Inspirations
- Style Material Design 3
- Instagram Stories (pour l'image)
- WhatsApp (pour les actions)
- Notion (pour les couleurs douces)
