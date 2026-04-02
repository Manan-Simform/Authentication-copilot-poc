export interface User {
    id: string;
    username: string;
    email: string;
    password?: string; // Optional for security reasons
}

export interface AuthResponse {
    accessToken: string;
    refreshToken?: string; // Optional for refresh token
    user: User;
}