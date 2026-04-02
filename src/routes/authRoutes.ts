import { Router } from 'express';
import AuthService from '../auth/authService';

const router = Router();
const authService = new AuthService();

router.post('/login', async (req, res) => {
    try {
        const { username, password } = req.body;
        const token = await authService.login(username, password);
        res.json({ token });
    } catch (error) {
        res.status(401).json({ message: error.message });
    }
});

router.post('/register', async (req, res) => {
    try {
        const { username, password } = req.body;
        await authService.register(username, password);
        res.status(201).json({ message: 'User registered successfully' });
    } catch (error) {
        res.status(400).json({ message: error.message });
    }
});

export default function setAuthRoutes(app) {
    app.use('/auth', router);
}