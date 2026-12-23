require('dotenv').config();
const express = require('express');
const mysql = require('mysql2/promise');
const cors = require('cors');
const path = require('path');
const crypto = require('crypto');

const hashPassword = (pwd) => crypto.createHash('sha256').update(pwd).digest('hex');

const app = express();
app.use(cors());
app.use(express.json());
app.use(express.static(path.join(__dirname, 'public')));

// MySQL ulanish pool
const pool = mysql.createPool({
    host: process.env.DB_HOST || 'localhost',
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD || '',
    database: process.env.DB_NAME || 'qalqon_ai',
    waitForConnections: true,
    connectionLimit: 10
});

// 1. Joriy foydalanuvchini olish
app.get('/api/user/:id', async (req, res) => {
    try {
        const [rows] = await pool.query('SELECT * FROM users WHERE id = ?', [req.params.id]);
        if (!rows.length) return res.status(404).json({ error: 'Foydalanuvchi topilmadi' });

        const [tests] = await pool.query(
            'SELECT * FROM test_results WHERE user_id = ? ORDER BY created_at DESC',
            [req.params.id]
        );
        res.json({ user: rows[0], tests });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// 2. Profilni yangilash
app.put('/api/user/:id', async (req, res) => {
    const { name, grade, level, phone } = req.body;
    try {
        await pool.query(
            'UPDATE users SET name = ?, grade = ?, level = ?, phone = ? WHERE id = ?',
            [name, grade, level, phone || null, req.params.id]
        );
        const [rows] = await pool.query('SELECT * FROM users WHERE id = ?', [req.params.id]);
        res.json(rows[0]);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// 3. Ball qo'shish
app.post('/api/user/:id/points', async (req, res) => {
    const { points, isReferral } = req.body;
    try {
        if (isReferral) {
            await pool.query(
                'UPDATE users SET points = points + ?, referrals_count = referrals_count + 1 WHERE id = ?',
                [points, req.params.id]
            );
        } else {
            await pool.query('UPDATE users SET points = points + ? WHERE id = ?', [points, req.params.id]);
        }
        const [rows] = await pool.query('SELECT * FROM users WHERE id = ?', [req.params.id]);
        res.json(rows[0]);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// 4. Ota-ona PIN-kodini tekshirish va yangilash
app.post('/api/user/:id/verify-pin', async (req, res) => {
    const { pin } = req.body;
    try {
        const [rows] = await pool.query('SELECT parent_pin FROM users WHERE id = ?', [req.params.id]);
        if (rows.length && rows[0].parent_pin === pin) {
            res.json({ valid: true });
        } else {
            res.status(401).json({ valid: false, error: "PIN-kod noto'g'ri" });
        }
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

app.put('/api/user/:id/pin', async (req, res) => {
    const { pin } = req.body;
    if (!/^\d{4}\$/.test(pin)) return res.status(400).json({ error: "PIN 4 ta raqamdan iborat bo'lishi kerak" });
    try {
        await pool.query('UPDATE users SET parent_pin = ? WHERE id = ?', [pin, req.params.id]);
        res.json({ success: true });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// 5. 10 talik yakuniy test natijasini saqlash
app.post('/api/tests', async (req, res) => {
    const { user_id, subject, correct_count, points_earned, tab_switches } = req.body;
    try {
        await pool.query(
            'INSERT INTO test_results (user_id, subject, correct_count, points_earned, tab_switches) VALUES (?, ?, ?, ?, ?)',
            [user_id, subject, correct_count, points_earned, tab_switches]
        );
        await pool.query('UPDATE users SET points = points + ? WHERE id = ?', [points_earned, user_id]);
        res.json({ success: true });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// 6. Oylik Reyting (faqat real foydalanuvchilar)
app.get('/api/leaderboard', async (req, res) => {
    try {
        const [rows] = await pool.query(
            'SELECT id, name, grade, level, points FROM users WHERE username IS NOT NULL ORDER BY points DESC, id ASC'
        );
        res.json(rows);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// 7. Savol va takliflar
app.get('/api/feedbacks', async (req, res) => {
    try {
        const [rows] = await pool.query('SELECT * FROM feedbacks ORDER BY created_at DESC');
        res.json(rows);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

app.post('/api/feedbacks', async (req, res) => {
    const { user_id, author_name, author_grade, type, subject, message, rating } = req.body;
    const ai_reply = `Murojaatingiz uchun rahmat, ${author_name}! "${subject}" mavzusidagi ${type.toLowerCase()}ingiz Qalqon AI jamoasi tomonidan qabul qilindi va tez orada ko'rib chiqiladi.`;
    try {
        const [result] = await pool.query(
            'INSERT INTO feedbacks (user_id, author_name, author_grade, type, subject, message, rating, ai_reply) VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
            [user_id, author_name, author_grade, type, subject, message, rating, ai_reply]
        );
        const [rows] = await pool.query('SELECT * FROM feedbacks WHERE id = ?', [result.insertId]);
        res.json(rows[0]);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

app.post('/api/feedbacks/:id/upvote', async (req, res) => {
    try {
        await pool.query('UPDATE feedbacks SET upvotes = upvotes + 1 WHERE id = ?', [req.params.id]);
        const [rows] = await pool.query('SELECT upvotes FROM feedbacks WHERE id = ?', [req.params.id]);
        res.json(rows[0]);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// 8. Savollarni MySQL bazasidan darajaga moslab olish
app.get('/api/questions', async (req, res) => {
    const { subject, level } = req.query;
    try {
        const [rows] = await pool.query(
            'SELECT * FROM questions WHERE subject = ? ORDER BY (level = ?) DESC, RAND()',
            [subject, level || "O'rta"]
        );
        const formatted = rows.map(r => ({
            id: r.id,
            q: r.question,
            opts: typeof r.options === 'string' ? JSON.parse(r.options) : r.options,
            ans: r.answer,
            diff: r.difficulty,
            pts: r.points
        }));
        res.json(formatted);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// 9. Ro'yxatdan o'tish (Register)
app.post('/api/auth/register', async (req, res) => {
    const { name, username, password, grade, level } = req.body;
    if (!name || !username || !password) {
        return res.status(400).json({ error: "Barcha maydonlarni to'ldiring!" });
    }
    try {
        const refCode = 'QALQON-' + Math.random().toString(36).substring(2, 6).toUpperCase();
        const [result] = await pool.query(
            'INSERT INTO users (name, username, password_hash, grade, level, referral_code) VALUES (?, ?, ?, ?, ?, ?)',
            [name, username.toLowerCase(), hashPassword(password), grade || 'Talaba (OTM)', level || "O'rta", refCode]
        );
        const [rows] = await pool.query('SELECT * FROM users WHERE id = ?', [result.insertId]);
        res.json({ user: rows[0] });
    } catch (err) {
        if (err.code === 'ER_DUP_ENTRY') {
            return res.status(400).json({ error: 'Bu login allaqachon band!' });
        }
        res.status(500).json({ error: err.message });
    }
});

// 10. Tizimga kirish (Login)
app.post('/api/auth/login', async (req, res) => {
    const { username, password } = req.body;
    try {
        const [rows] = await pool.query(
            'SELECT * FROM users WHERE username = ? AND password_hash = ?',
            [username.toLowerCase(), hashPassword(password)]
        );
        if (!rows.length) {
            return res.status(401).json({ error: "Login yoki parol noto'g'ri!" });
        }
        res.json({ user: rows[0] });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// 11. Pingvi Ustoz (Gemini AI + suhbat xotirasi + 503 da qayta urinish)
app.post('/api/chat', async (req, res) => {
    const { message, history, subject, currentQuestion, userName } = req.body;
    const apiKey = process.env.GEMINI_API_KEY;

    if (!apiKey) {
        return res.status(500).json({ reply: "🐧 Kechirasiz, .env faylida GEMINI_API_KEY kiritilmagan!" });
    }

    const systemPrompt = `Sen "Pingvi Ustoz"san — Qalqon AI ta'lim platformasining mehribon, quvnoq va bilimdon AI o'qituvchisisan.
O'quvchining ismi: ${userName || "O'quvchi"}.
Hozirgi fan: ${subject || 'Umumiy'}.
Ekrandagi joriy mashq: ${currentQuestion || "Yo'q"}.
Qoidalar:
- Faqat o'zbek tilida, qisqa, tushunarli va do'stona javob ber (3-4 gapdan oshmasin).
- Agar o'quvchi mashqda yordam so'rasa, tayyor javobni shunchaki aytib qo'yma, balki qanday yechish kerakligini tushuntirib yo'naltir.
- Faqat ta'limiy va xavfsiz mavzularda gaplash.`;

    const contents = [];
    if (Array.isArray(history)) {
        history.slice(-8).forEach(h => {
            contents.push({ role: h.role === 'model' ? 'model' : 'user', parts: [{ text: h.text }] });
        });
    }
    contents.push({ role: 'user', parts: [{ text: message }] });

    const url = `https://generativelanguage.googleapis.com/v1beta/models/gemini-3.5-flash-lite:generateContent?key=${apiKey}`;
    const payload = {
        system_instruction: { parts: [{ text: systemPrompt }] },
        contents
    };

    try {
        let data = null;
        let status = 200;

        for (let attempt = 1; attempt <= 3; attempt++) {
            const response = await fetch(url, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(payload)
            });
            status = response.status;
            data = await response.json();

            if (status !== 503) break;
            if (attempt < 3) await new Promise(r => setTimeout(r, 1500));
        }

        const reply = data?.candidates?.[0]?.content?.parts?.[0]?.text;

        if (!reply) {
            if (status === 429) {
                return res.status(429).json({ reply: "🐧 Biroz shoshildingiz! 5-10 soniya kutib qayta yozing." });
            }
            if (status === 503) {
                return res.status(503).json({ reply: "🐧 Hozir AI serverlari biroz band. 10 soniyadan keyin qayta urinib ko'ring!" });
            }
            return res.status(500).json({ reply: `🐧 Xatolik: ${data?.error?.message || "AI javob qaytara olmadi."}` });
        }

        res.json({ reply });
    } catch (err) {
        res.status(500).json({ reply: "🐧 Internet yoki serverda xatolik yuz berdi." });
    }
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`Qalqon AI server ishga tushdi: http://localhost:${PORT}`));
