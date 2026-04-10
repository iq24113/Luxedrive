const express = require('express');
const path = require('path');
const bodyParser = require('body-parser');
const bcrypt = require('bcrypt');
const session = require('express-session');
const con = require('./DB_Conn.js');

const app = express();
const publicpath = path.join(__dirname, 'public');

// Middleware
app.use(bodyParser.urlencoded({ extended: true }));
app.use(bodyParser.json());
app.use(express.static(publicpath));
app.use(session({
  secret: 'carrental_secret_2024',
  resave: false,
  saveUninitialized: false,
  cookie: { secure: false, maxAge: 24 * 60 * 60 * 1000 } // 24 hours
}));

// ─────────────────────────────────────────────
// AUTH MIDDLEWARE
// ─────────────────────────────────────────────
function isLoggedIn(req, res, next) {
  if (req.session && req.session.user) return next();
  return res.status(401).json({ error: 'Please login first' });
}

// ─────────────────────────────────────────────
// PAGE ROUTES
// ─────────────────────────────────────────────
app.get('/', (req, res) => res.sendFile(path.join(publicpath, 'index.html')));
app.get('/home', (req, res) => res.sendFile(path.join(publicpath, 'index.html')));
app.get('/login', (req, res) => res.sendFile(path.join(publicpath, 'login.html')));
app.get('/register', (req, res) => res.sendFile(path.join(publicpath, 'register.html')));
app.get('/cars', (req, res) => res.sendFile(path.join(publicpath, 'cars.html')));
app.get('/car-detail', (req, res) => res.sendFile(path.join(publicpath, 'car-detail.html')));
app.get('/dashboard', (req, res) => res.sendFile(path.join(publicpath, 'dashboard.html')));
app.get('/contact', (req, res) => res.sendFile(path.join(publicpath, 'contact.html')));

// ─────────────────────────────────────────────
// AUTH API ROUTES
// ─────────────────────────────────────────────

// Register
app.post('/api/register', (req, res) => {
  const { name, email, password, cpass, phone, address, gender } = req.body;

  if (!name || !email || !password) return res.json({ success: false, message: 'All fields are required' });
  if (password !== cpass) return res.json({ success: false, message: 'Passwords do not match' });
  if (password.length < 6) return res.json({ success: false, message: 'Password must be at least 6 characters' });

  const checkSql = 'SELECT id FROM users WHERE email = ?';
  con.query(checkSql, [email], (err, result) => {
    if (err) return res.json({ success: false, message: 'Database error' });
    if (result.length > 0) return res.json({ success: false, message: 'Email already registered' });

    bcrypt.hash(password, 10, (err, hashedPassword) => {
      if (err) return res.json({ success: false, message: 'Encryption error' });

      const sql = 'INSERT INTO users (name, email, password, phone, address, gender) VALUES (?, ?, ?, ?, ?, ?)';
      con.query(sql, [name, email, hashedPassword, phone, address, gender], (err, result) => {
        if (err) return res.json({ success: false, message: 'Registration failed' });
        req.session.user = { id: result.insertId, name, email };
        res.json({ success: true, message: 'Registered successfully!', user: { name, email } });
      });
    });
  });
});

// Login
app.post('/api/login', (req, res) => {
  const { email, password } = req.body;
  if (!email || !password) return res.json({ success: false, message: 'Email and password required' });

  const sql = 'SELECT * FROM users WHERE email = ?';
  con.query(sql, [email], (err, result) => {
    if (err) return res.json({ success: false, message: 'Database error' });
    if (result.length === 0) return res.json({ success: false, message: 'Invalid email or password' });

    bcrypt.compare(password, result[0].password, (err, isMatch) => {
      if (err || !isMatch) return res.json({ success: false, message: 'Invalid email or password' });

      req.session.user = { id: result[0].id, name: result[0].name, email: result[0].email };
      res.json({ success: true, message: 'Login successful!', user: { name: result[0].name, email: result[0].email } });
    });
  });
});

// Logout
app.post('/api/logout', (req, res) => {
  req.session.destroy();
  res.json({ success: true });
});

// Get session user
app.get('/api/me', (req, res) => {
  if (req.session && req.session.user) {
    res.json({ loggedIn: true, user: req.session.user });
  } else {
    res.json({ loggedIn: false });
  }
});

// ─────────────────────────────────────────────
// CARS API ROUTES
// ─────────────────────────────────────────────

// Get all categories
app.get('/api/categories', (req, res) => {
  con.query('SELECT * FROM categories', (err, result) => {
    if (err) return res.json({ success: false });
    res.json({ success: true, data: result });
  });
});

// Get all cars (with optional category filter)
app.get('/api/cars', (req, res) => {
  const { category, brand, search } = req.query;
  let sql = `SELECT c.*, cat.name as category_name FROM cars c 
             LEFT JOIN categories cat ON c.category_id = cat.id WHERE c.available = 1`;
  const params = [];

  if (category) { sql += ' AND c.category_id = ?'; params.push(category); }
  if (brand) { sql += ' AND c.brand = ?'; params.push(brand); }
  if (search) { sql += ' AND (c.brand LIKE ? OR c.model LIKE ?)'; params.push(`%${search}%`, `%${search}%`); }

  con.query(sql, params, (err, result) => {
    if (err) return res.json({ success: false, message: err.message });
    res.json({ success: true, data: result });
  });
});

// Get single car
app.get('/api/cars/:id', (req, res) => {
  const sql = `SELECT c.*, cat.name as category_name FROM cars c 
               LEFT JOIN categories cat ON c.category_id = cat.id WHERE c.id = ?`;
  con.query(sql, [req.params.id], (err, result) => {
    if (err) return res.json({ success: false });
    if (result.length === 0) return res.json({ success: false, message: 'Car not found' });
    res.json({ success: true, data: result[0] });
  });
});

// Get featured cars (2 per category)
app.get('/api/featured', (req, res) => {
  const sql = `SELECT c.*, cat.name as category_name FROM cars c 
               LEFT JOIN categories cat ON c.category_id = cat.id 
               WHERE c.available = 1 ORDER BY c.id LIMIT 8`;
  con.query(sql, (err, result) => {
    if (err) return res.json({ success: false });
    res.json({ success: true, data: result });
  });
});

// ─────────────────────────────────────────────
// BOOKING API ROUTES
// ─────────────────────────────────────────────

app.post('/api/book', isLoggedIn, (req, res) => {
  const { car_id, rental_type, start_date, end_date, total_price } = req.body;
  const user_id = req.session.user.id;

  const sql = 'INSERT INTO bookings (user_id, car_id, rental_type, start_date, end_date, total_price) VALUES (?, ?, ?, ?, ?, ?)';
  con.query(sql, [user_id, car_id, rental_type, start_date, end_date, total_price], (err, result) => {
    if (err) return res.json({ success: false, message: 'Booking failed' });
    res.json({ success: true, message: 'Booking confirmed!', booking_id: result.insertId });
  });
});

app.get('/api/my-bookings', isLoggedIn, (req, res) => {
  const sql = `SELECT b.*, c.brand, c.model, c.image_url FROM bookings b 
               JOIN cars c ON b.car_id = c.id WHERE b.user_id = ? ORDER BY b.created_at DESC`;
  con.query(sql, [req.session.user.id], (err, result) => {
    if (err) return res.json({ success: false });
    res.json({ success: true, data: result });
  });
});

// ─────────────────────────────────────────────
// CONTACT API
// ─────────────────────────────────────────────

app.post('/api/contact', (req, res) => {
  const { name, email, message } = req.body;
  const sql = 'INSERT INTO contact_messages (name, email, message) VALUES (?, ?, ?)';
  con.query(sql, [name, email, message], (err) => {
    if (err) return res.json({ success: false, message: 'Failed to send message' });
    res.json({ success: true, message: 'Message sent successfully!' });
  });
});

// 404
app.get('*', (req, res) => res.sendFile(path.join(publicpath, '404.html')));

app.listen(6600, () => console.log('🚗 Car Rental Server running on http://localhost:6600'));
