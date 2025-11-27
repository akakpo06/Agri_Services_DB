# Plateforme Producteurs ↔ Acheteurs (Backend Supabase)

## Description

Backend d'une plateforme où les producteurs publient leurs produits agricoles et les acheteurs peuvent passer des commandes.  

Fonctionnalités :  
- Authentification (email/password ou téléphone)  
- Base de données relationnelle sécurisée (RLS)  
- API REST auto-générée  
- Stockage d’images de produits  
- Support Realtime pour les changements en temps réel  

---

## Prérequis

- Node.js ≥ 18 / Flutter  
- NPM ou Yarn / Flutter SDK  
- Accès à un projet Supabase (URL + Key)  
- Git  

---

## Installation

### Web

```bash
git clone https://github.com/votre-compte/web-backend.git
cd web-backend
npm install @supabase/supabase-js
````

### Flutter

```bash
flutter pub add supabase_flutter
```

---

## Configuration

Fichier `.env` (Web) :

```env
SUPABASE_URL=https://kylsoygzavoewddxhbju.supabase.co
SUPABASE_KEY=VOTRE_SUPABASE_ANON_KEY
```

Initialisation du client Supabase :

### Web (JS)

```javascript
import { createClient } from '@supabase/supabase-js'

const supabaseUrl = process.env.SUPABASE_URL
const supabaseKey = process.env.SUPABASE_KEY
const supabase = createClient(supabaseUrl, supabaseKey)
```

### Flutter (Dart)

```dart
import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;
```

---

## Structure de la base de données

### Profiles

| Colonne    | Type      | Obligatoire |
| ---------- | --------- | ----------- |
| id         | UUID      | Oui         |
| full_name  | String    | Oui         |
| phone      | String    | Non         |
| role       | String    | Oui         |
| region     | String    | Non         |
| created_at | Timestamp | Non         |

### Products

| Colonne     | Type      | Obligatoire |
| ----------- | --------- | ----------- |
| id          | BigInt    | Oui         |
| producer_id | UUID      | Oui         |
| name        | String    | Oui         |
| description | String    | Non         |
| price       | Numeric   | Oui         |
| unit        | String    | Non         |
| stock       | Integer   | Non         |
| region      | String    | Non         |
| image_url   | String    | Non         |
| created_at  | Timestamp | Non         |

### Orders

| Colonne      | Type      | Obligatoire |
| ------------ | --------- | ----------- |
| id           | BigInt    | Oui         |
| buyer_id     | UUID      | Oui         |
| status       | String    | Non         |
| total_amount | Numeric   | Non         |
| created_at   | Timestamp | Non         |

### Order_Items

| Colonne    | Type    | Obligatoire |
| ---------- | ------- | ----------- |
| id         | BigInt  | Oui         |
| order_id   | BigInt  | Oui         |
| product_id | BigInt  | Oui         |
| quantity   | Integer | Oui         |
| unit_price | Numeric | Oui         |

---

## Endpoints & Exemples

### Profiles

#### Web (JS)

```javascript
const { data: profiles } = await supabase.from('profiles').select('*');

await supabase.from('profiles').insert([
  { id: 'uuid_user', full_name: 'Jean Dupont', role: 'producer' }
]).select();

await supabase.from('profiles').update({ phone: '12345678' }).eq('id', 'uuid_user');

await supabase.from('profiles').delete().eq('id', 'uuid_user');
```

#### Flutter (Dart)

```dart
final profiles = await supabase.from('profiles').select().execute();
await supabase.from('profiles').insert({'id':'uuid_user','full_name':'Jean Dupont','role':'producer'}).execute();
await supabase.from('profiles').update({'phone':'12345678'}).eq('id','uuid_user').execute();
await supabase.from('profiles').delete().eq('id','uuid_user').execute();
```

---

### Products

#### Web (JS)

```javascript
const { data: products } = await supabase.from('products').select('*');

await supabase.from('products').insert([
  { producer_id: 'uuid_producer', name: 'Tomate', price: 1000 }
]).select();

await supabase.from('products').update({ stock: 50 }).eq('id', 1);

await supabase.from('products').delete().eq('id', 1);
```

#### Flutter (Dart)

```dart
final products = await supabase.from('products').select().execute();
await supabase.from('products').insert({'producer_id':'uuid','name':'Tomate','price':1000}).execute();
await supabase.from('products').update({'stock':50}).eq('id',1).execute();
await supabase.from('products').delete().eq('id',1).execute();
```

---

### Orders

#### Web (JS)

```javascript
const { data: orders } = await supabase.from('orders').select('*');

await supabase.from('orders').insert([
  { buyer_id: 'uuid_buyer', status: 'pending', total_amount: 5000 }
]).select();

await supabase.from('orders').update({ status: 'completed' }).eq('id', 1);

await supabase.from('orders').delete().eq('id', 1);
```

#### Flutter (Dart)

```dart
final orders = await supabase.from('orders').select().execute();
await supabase.from('orders').insert({'buyer_id':'uuid_buyer','status':'pending','total_amount':5000}).execute();
await supabase.from('orders').update({'status':'completed'}).eq('id',1).execute();
await supabase.from('orders').delete().eq('id',1).execute();
```

---

### Order_Items

#### Web (JS)

```javascript
const { data: orderItems } = await supabase.from('order_items').select('*');

await supabase.from('order_items').insert([
  { order_id: 1, product_id: 1, quantity: 2, unit_price: 1000 }
]).select();

await supabase.from('order_items').update({ quantity: 3 }).eq('id', 1);

await supabase.from('order_items').delete().eq('id', 1);
```

#### Flutter (Dart)

```dart
final orderItems = await supabase.from('order_items').select().execute();
await supabase.from('order_items').insert({'order_id':1,'product_id':1,'quantity':2,'unit_price':1000}).execute();
await supabase.from('order_items').update({'quantity':3}).eq('id',1).execute();
await supabase.from('order_items').delete().eq('id',1).execute();
```

---

## Realtime

### Web (JS)

```javascript
const productsChannel = supabase.channel('products')
  .on('postgres_changes', { event: '*', schema: 'public', table: 'products' }, payload => {
    console.log('Changement reçu !', payload)
  })
  .subscribe()
```

### Flutter (Dart)

```dart
final subscription = supabase.from('products').on(SupabaseEventTypes.all, (payload) {
  print('Changement reçu: ${payload.newRecord}');
}).subscribe();
```

---

## Authentification

* **Sign Up Email/Password**

```javascript
let { data, error } = await supabase.auth.signUp({
  email: 'someone@email.com',
  password: 'password'
})
```

* **Login Email/Password**

```javascript
let { data, error } = await supabase.auth.signInWithPassword({
  email: 'someone@email.com',
  password: 'password'
})
```

* **Login Magic Link**

```javascript
let { data, error } = await supabase.auth.signInWithOtp({
  email: 'someone@email.com'
})
```

* **Phone Signup/Login**

```javascript
let { data, error } = await supabase.auth.signUp({
  phone: '+22890000000',
  password: 'password'
})
```

---

## Sécurité & RLS

* Producteurs : peuvent modifier uniquement leurs produits
* Acheteurs : peuvent voir seulement leurs commandes
* Tous les utilisateurs peuvent lire les produits publics
