# 📱 Format de Notification pour Versets Quotidiens

## 🎨 Design Moderne et Convivial

### ✨ Caractéristiques Visuelles

#### 🌈 Palette de Couleurs
- **Violet Principal** : `#9D50DD` - Couleur de la marque, spirituelle et moderne
- **Fond Sombre** : `#1A1A2E` - Contraste élégant pour le texte
- **Bleu Action** : `#4A90E2` - Bouton de partage attrayant
- **LED Violette** : Notification lumineuse assortie à la marque

#### 📐 Style Visuel
- ✅ **Icônes arrondies** - Look moderne et doux
- ✅ **Images arrondies** - Grande image avec coins arrondis
- ✅ **Emoji intégré** - 📖 dans le titre pour un aspect chaleureux
- ✅ **Badge numérique** - Compteur de nouvelles notifications
- ✅ **Ticker animé** - "Nouveau verset disponible 🌟"

#### 🎭 Layout Adaptatif
- **Avec image** : `BigPicture` - Grande image immersive du verset
- **Sans image** : `BigText` - Texte étendu pour lecture complète
- **Résumé** : "Verset du jour" affiché en bas

### 🔘 Boutons d'Action Interactifs

#### Bouton 1 : Lire le verset 👁️
- Couleur : Violet `#9D50DD`
- Action : Ouvre l'app sur `/overview`
- Auto-dismiss : Oui (ferme la notification)
- Visible en mode compact

#### Bouton 2 : Partager 💙
- Couleur : Bleu `#4A90E2`
- Action : Partage le verset (à implémenter)
- Auto-dismiss : Non (reste visible)
- Visible en mode compact

## Configuration de la notification dans Firebase Console

### 🎯 Option 1 : Notification avec données (Recommandée)

#### Notification Title
```
Verset du Jour 📖
```

#### Notification Body
```
"Car Dieu a tant aimé le monde..." - Jean 3:16
```

#### Données additionnelles (Data payload)
```json
{
  "navigate_to": "/overview",
  "image": "https://example.com/verse-image.jpg",
  "verse_reference": "Jean 3:16",
  "verse_text": "Car Dieu a tant aimé le monde qu'il a donné son Fils unique..."
}
```

### 🎯 Option 2 : Notification avec image (Android)

Dans Firebase Console, section "Options additionnelles" :
- **Image URL** : `https://example.com/verse-background.jpg`

### 📋 Format JSON complet pour l'API FCM

```json
{
  "to": "DEVICE_FCM_TOKEN",
  "notification": {
    "title": "Verset du Jour 📖",
    "body": "Car Dieu a tant aimé le monde... - Jean 3:16",
    "android": {
      "image": "https://example.com/verse-image.jpg"
    }
  },
  "data": {
    "navigate_to": "/overview",
    "image": "https://example.com/verse-image.jpg",
    "image_url": "https://example.com/verse-image.jpg",
    "verse_reference": "Jean 3:16",
    "verse_text": "Car Dieu a tant aimé le monde..."
  },
  "android": {
    "priority": "high",
    "notification": {
      "channel_id": "daily_verse_channel",
      "priority": "max",
      "default_sound": true,
      "default_vibrate_timings": true
    }
  }
}
```

## ✨ Caractéristiques des notifications

### 🎯 Affichage Heads-Up (Surimpression sur l'écran)
- ✅ **Affichage en surimpression** : La notification apparaît directement sur l'écran, même dans une autre app
- ✅ Priorité maximale (Importance.Max)
- ✅ `fullScreenIntent: true` - Force l'affichage en plein écran/heads-up
- ✅ `criticalAlert: true` - Alerte critique pour Android 12+
- ✅ Son et vibration activés
- ✅ Réveil automatique de l'écran
- ✅ Permission `USE_FULL_SCREEN_INTENT` activée

### 📱 Comportement de l'affichage
La notification s'affiche comme une **bannière flottante en haut de l'écran** :
- L'utilisateur peut lire le titre, le texte et voir l'image directement
- Reste visible quelques secondes avant de se replier
- Cliquable pour ouvrir l'app
- Ne nécessite pas d'ouvrir le panneau de notifications

### Support d'Image
- ✅ Grande image (BigPicture layout)
- ✅ Icône large
- ✅ Plusieurs sources d'image supportées :
  - `notification.android.image`
  - `data.image`
  - `data.image_url`

### Navigation
- ✅ Clic sur la notification → Navigation vers `/overview`
- ✅ Route personnalisable via `data.navigate_to`

## 🧪 Test de Notification

### Depuis Firebase Console
1. Allez dans **Cloud Messaging**
2. Cliquez sur **Send your first message**
3. Remplissez :
   - Titre : `Verset du Jour 📖`
   - Texte : `Car Dieu a tant aimé le monde... - Jean 3:16`
4. Dans **Options additionnelles** :
   - URL de l'image : `https://picsum.photos/800/400`
5. Dans **Données personnalisées** :
   - Clé: `navigate_to`, Valeur: `/overview`

### Test avec curl
```bash
curl -X POST https://fcm.googleapis.com/fcm/send \
  -H "Authorization: Bearer YOUR_SERVER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "to": "DEVICE_TOKEN",
    "notification": {
      "title": "Verset du Jour 📖",
      "body": "Réjouissez-vous toujours dans le Seigneur - Philippiens 4:4"
    },
    "data": {
      "navigate_to": "/overview",
      "image": "https://picsum.photos/800/400"
    }
  }'
```

## 📱 Comportement

### Quand l'app est fermée (Terminated)
- Notification s'affiche en bannière
- Clic → Ouvre l'app sur `/overview`

### Quand l'app est en arrière-plan (Background)
- Notification s'affiche en bannière
- Clic → Navigation vers `/overview`

### Quand l'app est active (Foreground)
- Notification s'affiche en bannière
- Clic → Navigation vers `/overview`

## 🎨 Personnalisation

Le canal de notification `daily_verse_channel` est configuré avec :
- Nom : "Versets Quotidiens"
- Couleur : `#9D50DD` (violet)
- Importance : Maximale
- Son : ✅
- Vibration : ✅
- Badge : ✅
