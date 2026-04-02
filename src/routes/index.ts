import { Router } from 'express';
import { setAuthRoutes } from './authRoutes';

export function setRoutes(app: Router) {
    const router = Router();
    setAuthRoutes(router);
    app.use('/api', router);
}