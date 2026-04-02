class AuthProvider {
    private users: Map<string, string>; // A simple in-memory store for users

    constructor() {
        this.users = new Map();
    }

    public registerUser(username: string, password: string): boolean {
        if (this.users.has(username)) {
            return false; // User already exists
        }
        this.users.set(username, password);
        return true; // User registered successfully
    }

    public authenticateUser(username: string, password: string): boolean {
        const storedPassword = this.users.get(username);
        return storedPassword === password; // Simple password check
    }

    public getAccessToken(username: string): string {
        // In a real application, you would generate a JWT or similar token
        return `token-for-${username}`; // Placeholder token
    }
}

export default AuthProvider;