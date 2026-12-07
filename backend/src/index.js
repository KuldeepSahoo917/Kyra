
const express = require('express');
const http = require('http');
const { Server } = require('socket.io');
const cors = require('cors');
const dotenv = require('dotenv');
const helmet = require('helmet');
const compression = require('compression');
const path = require('path');
const fs = require('fs');
const morgan = require('morgan');

const connectDB = require('./config/db');
const setupSocket = require('./socket/socketHandler');

// Routes
const authRoutes = require('./routes/auth');
const projectRoutes = require('./routes/projects');
const taskRoutes = require('./routes/tasks');
const commentRoutes = require('./routes/comments');
const notificationRoutes = require('./routes/notifications');

dotenv.config();

const CLIENT_URL = process.env.CLIENT_URL || 'http://localhost:5173';

const app = express();
const server = http.createServer(app);

const io = new Server(server, {
    cors: {
        origin: CLIENT_URL,
        methods: ['GET', 'POST', 'PUT', 'DELETE'],
        credentials: true,
    },
});

// Make io accessible in controllers via req.app.get('io')
app.set('io', io);

// Middleware
app.use(helmet({
    contentSecurityPolicy: false,
}));

app.use(compression());

app.use(
    cors({
        origin: CLIENT_URL,
        credentials: true,
    })
);

app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Static uploads (attachments)
app.use('/uploads', express.static(path.join(__dirname, '../uploads')));

// API Routes
app.use('/api/auth', authRoutes);
app.use('/api/projects', projectRoutes);
app.use('/api/tasks', taskRoutes);
app.use('/api/comments', commentRoutes);
app.use('/api/notifications', notificationRoutes);

// Health check
app.get('/api/health', (req, res) => {
    res.json({
        status: 'OK',
        time: new Date().toISOString()
    });
});

// Serve frontend in production
if (process.env.NODE_ENV === 'production') {

    const frontendPath = path.resolve(
        __dirname,
        '../../frontend/dist'
    );

    // 1. Serve frontend static files (JS, CSS, images)
    app.use(express.static(frontendPath));

    // 2. Handle unknown API routes
    app.use('/api', (req, res) => {
        res.status(404).json({
            message: `API route ${req.originalUrl} not found`
        });
    });

    // 3. React frontend fallback
    app.use((req, res, next) => {
        if (req.method !== 'GET') {
            return next();
        }

        res.sendFile(
            path.join(frontendPath, 'index.html'),
            (err) => {
                if (err) next(err);
            }
        );
    });

} else {

    // 404 handler for development
    app.use((req, res) => {
        res.status(404).json({
            message: `Route ${req.originalUrl} not found`
        });
    });

}

// Global error handler
app.use((err, req, res, next) => {
    console.error(
        process.env.NODE_ENV === 'production'
            ? err.message
            : err.stack
    );

    const statusCode = res.statusCode === 200 ? 500 : res.statusCode;

    res.status(statusCode).json({
        message: err.message || 'Internal Server Error',
        stack: process.env.NODE_ENV === 'production' ? null : err.stack,
    });
});

// Setup Socket.io
setupSocket(io);

const PORT = process.env.PORT || 5000;

const startServer = async () => {
    try {
        await connectDB();

        server.listen(PORT, () => {
            console.log(`Server running on port ${PORT}`);
        });
    } catch (error) {
        console.error(`Server startup failed: ${error.message}`);
        process.exit(1);
    }
};

if (require.main === module) {
    startServer();
}

module.exports = { app, server, startServer };