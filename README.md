# 🚗 LUXEDRIVE — Premium Car Rental Website

A full-stack car rental website built with Node.js, Express, MySQL & vanilla JS.

---

## 📁 Project Structure

```
carrental/
├── index.js              ← Backend (Express server + all API routes)
├── DB_Conn.js            ← MySQL database connection
├── database.sql          ← SQL schema + seed data (run this first!)
├── package.json
└── public/               ← Frontend pages
    ├── index.html        ← 🏠 Home page (hero, featured cars, SUVs, luxury)
    ├── cars.html         ← 🚘 All cars with filter by category
    ├── car-detail.html   ← 🔍 Individual car with features, pricing & contact
    ├── dashboard.html    ← 👤 User dashboard (bookings, stats)
    └── contact.html      ← 📬 Contact form
```

---

## ⚙️ Setup Instructions

### Step 1: Database
1. Open **MySQL Workbench**
2. Run the entire `database.sql` file
3. This creates the `car_rental` database with all tables and sample cars

### Step 2: Update DB credentials
Edit `DB_Conn.js`:
```js
const con = mysql.createConnection({
  host: "localhost",
  user: "root",          // your MySQL username
  password: "root1",     // your MySQL password
  database: "car_rental"
});
```

### Step 3: Install dependencies
```bash
npm install
```

### Step 4: Start the server
```bash
npm start
```

### Step 5: Open in browser
```
http://localhost:6600
```

---

## ✨ Features

### Frontend
- 🎨 Dark luxury aesthetic with gold accents
- 📱 Fully responsive (mobile, tablet, desktop)
- 🔐 Sign In / Register modals on home + fleet pages
- 🧭 Smart navbar (changes when logged in)
- 🚙 SUV section with full-screen cards
- 👑 Luxury collection showcase
- 💰 4 rental tiers per car (1hr / 6hr / 12hr / 1day)
- 📞 Direct contact (Call / WhatsApp / Email) per car
- 📊 User dashboard with booking history

### Backend (REST API)
| Method | Route | Description |
|--------|-------|-------------|
| POST | /api/register | User registration |
| POST | /api/login | User login |
| POST | /api/logout | User logout |
| GET | /api/me | Get session user |
| GET | /api/cars | All cars (filter by category/brand/search) |
| GET | /api/cars/:id | Single car details |
| GET | /api/featured | Featured cars for homepage |
| GET | /api/categories | All categories |
| POST | /api/book | Create booking (auth required) |
| GET | /api/my-bookings | User's bookings (auth required) |
| POST | /api/contact | Contact form submission |

### Car Categories
1. **SUV** — BMW X5, Mercedes GLE, Toyota Fortuner, Kia Seltos, Hyundai Creta, Jeep Wrangler
2. **Luxury** — Rolls Royce Ghost, Bentley Continental GT, Lamborghini Urus, Porsche Cayenne
3. **Branded** — BMW 5 Series, Audi A6, Mercedes E-Class
4. **Economy** — Maruti Swift, Hyundai i20, Tata Nexon EV
5. **Sports** — Ferrari 488 GTB, McLaren 720S

---

## 🛠 Tech Stack
- **Backend**: Node.js, Express.js
- **Database**: MySQL
- **Auth**: bcrypt + express-session
- **Frontend**: HTML5, CSS3 (no framework), Vanilla JS
- **Fonts**: Playfair Display + Outfit (Google Fonts)
- **Icons**: Font Awesome 6

---

## 📝 Adding More Cars
Run INSERT statements in MySQL Workbench:
```sql
USE car_rental;
INSERT INTO cars 
  (brand, model, category_id, year, color, seats, fuel_type, transmission, 
   features, image_url, price_per_hour, price_6hours, price_12hours, price_per_day,
   contact_name, contact_phone, contact_email)
VALUES
  ('Brand', 'Model Name', 1, 2024, 'Color', 5, 'petrol', 'automatic',
   'Feature1, Feature2, Feature3',
   'https://images.unsplash.com/photo-YOUR_PHOTO?w=800',
   500, 2500, 4500, 7000,
   'Contact Name', '+91-XXXXXXXXXX', 'contact@email.com');
```

Category IDs: 1=SUV, 2=Luxury, 3=Branded, 4=Economy, 5=Sports
