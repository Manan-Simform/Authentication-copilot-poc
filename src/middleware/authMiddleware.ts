import { Request, Response, NextFunction } from 'express';
import { AuthService } from '../auth/authService';

const authService = new AuthService();

export const checkAuth = (req: Request, res: Response, next: NextFunction) => {
    const token = req.headers['authorization'];

    if (!token) {
        return res.status(401).json({ message: 'No token provided' });
    }

    authService.validateToken(token)
        .then(() => next())
        .catch(() => res.status(403).json({ message: 'Invalid token' }));
};