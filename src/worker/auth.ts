import { getCookie, setCookie, deleteCookie } from "hono/cookie";
import type { Context } from "hono";

const SESSION_COOKIE_NAME = "session_token";
const SESSION_DURATION = 60 * 24 * 60 * 60 * 1000; // 60 days in milliseconds

interface Session {
  userId: number;
  email: string;
  companyId: number | null;
  createdAt: number;
}

// In-memory session store (for local development)
// In production, you'd want to use a proper database or KV store
const sessions = new Map<string, Session>();

// Simple password hashing using Web Crypto API
async function hashPassword(password: string): Promise<string> {
  const encoder = new TextEncoder();
  const data = encoder.encode(password);
  const hashBuffer = await crypto.subtle.digest("SHA-256", data);
  const hashArray = Array.from(new Uint8Array(hashBuffer));
  return hashArray.map((b) => b.toString(16).padStart(2, "0")).join("");
}

async function verifyPassword(password: string, hash: string): Promise<boolean> {
  const passwordHash = await hashPassword(password);
  return passwordHash === hash;
}

function generateSessionToken(): string {
  const array = new Uint8Array(32);
  crypto.getRandomValues(array);
  return Array.from(array)
    .map((b) => b.toString(16).padStart(2, "0"))
    .join("");
}

export async function login(
  c: Context,
  email: string,
  password: string
): Promise<{ success: boolean; error?: string; user?: any }> {
  const user = await c.env.DB
    .prepare("SELECT * FROM users WHERE email = ? AND is_active = 1")
    .bind(email)
    .first<{
      id: number;
      email: string;
      password_hash: string;
      full_name: string;
      company_id: number | null;
    }>();

  if (!user) {
    return { success: false, error: "Credenciais inválidas" };
  }

  const isValid = await verifyPassword(password, user.password_hash);
  if (!isValid) {
    return { success: false, error: "Credenciais inválidas" };
  }

  const sessionToken = generateSessionToken();
  const session: Session = {
    userId: user.id,
    email: user.email,
    companyId: user.company_id,
    createdAt: Date.now(),
  };

  sessions.set(sessionToken, session);

  setCookie(c, SESSION_COOKIE_NAME, sessionToken, {
    httpOnly: true,
    path: "/",
    sameSite: "lax",
    secure: false, // Set to true in production with HTTPS
    maxAge: 60 * 24 * 60 * 60, // 60 days
  });

  return {
    success: true,
    user: {
      id: user.id,
      email: user.email,
      full_name: user.full_name,
      company_id: user.company_id,
    },
  };
}

export function logout(c: Context): void {
  const sessionToken = getCookie(c, SESSION_COOKIE_NAME);
  if (sessionToken) {
    sessions.delete(sessionToken);
  }
  deleteCookie(c, SESSION_COOKIE_NAME, {
    path: "/",
  });
}

export function getSession(c: Context): Session | null {
  const sessionToken = getCookie(c, SESSION_COOKIE_NAME);
  if (!sessionToken) {
    return null;
  }

  const session = sessions.get(sessionToken);
  if (!session) {
    return null;
  }

  // Check if session is expired
  if (Date.now() - session.createdAt > SESSION_DURATION) {
    sessions.delete(sessionToken);
    return null;
  }

  return session;
}

export async function authMiddleware(c: Context, next: () => Promise<void>) {
  const session = getSession(c);
  if (!session) {
    return c.json({ error: "Não autenticado" }, 401);
  }

  c.set("user", {
    id: session.userId,
    email: session.email,
    company_id: session.companyId,
  });

  await next();
}

export async function createUser(
  c: Context,
  email: string,
  password: string,
  fullName: string,
  companyId: number | null = null
): Promise<{ success: boolean; error?: string; userId?: number }> {
  const passwordHash = await hashPassword(password);

  try {
    const result = await c.env.DB
      .prepare(
        `INSERT INTO users (email, password_hash, full_name, company_id, role, is_active, created_at, updated_at)
         VALUES (?, ?, ?, ?, 'client', 1, datetime('now'), datetime('now'))`
      )
      .bind(email, passwordHash, fullName, companyId)
      .run();

    return { success: true, userId: result.meta.last_row_id };
  } catch (error: any) {
    if (error.message?.includes("UNIQUE constraint failed")) {
      return { success: false, error: "Email já cadastrado" };
    }
    return { success: false, error: "Erro ao criar usuário" };
  }
}
