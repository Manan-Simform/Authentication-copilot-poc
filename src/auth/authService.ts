export class AuthService {
    private authProvider: AuthProvider;

    constructor(authProvider: AuthProvider) {
        this.authProvider = authProvider;
    }

    async registerUser(userData: any): Promise<any> {
        // Logic for user registration
        return this.authProvider.register(userData);
    }

    async loginUser(credentials: any): Promise<any> {
        // Logic for user login
        return this.authProvider.authenticateUser(credentials);
    }

    async validateToken(token: string): Promise<boolean> {
        // Logic for token validation
        return this.authProvider.validateToken(token);
    }
}