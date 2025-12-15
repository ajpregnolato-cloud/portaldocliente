import { Hono } from "hono";
import { cors } from "hono/cors";
import { login, logout, authMiddleware, getSession } from "./auth";
import type {
  Collection,
  Invoice,
  MTR,
  CDF,
  WasteTimeline,
  Document,
  SupportTicket,
  Company,
  DashboardStats,
  CreateSupportTicketRequest,
} from "@/shared/types";
import { CreateSupportTicketSchema } from "@/shared/types";

const app = new Hono<{ Bindings: Env }>();

app.use("/*", cors({
  origin: "*",
  credentials: true,
}));

// ==========================================
// AUTHENTICATION ENDPOINTS
// ==========================================

// Login endpoint
app.post("/api/login", async (c) => {
  const body = await c.req.json();
  const { email, password } = body;

  if (!email || !password) {
    return c.json({ error: "Email e senha são obrigatórios" }, 400);
  }

  const result = await login(c, email, password);
  
  if (!result.success) {
    return c.json({ error: result.error }, 401);
  }

  return c.json({ user: result.user }, 200);
});

// Logout endpoint
app.post("/api/logout", async (c) => {
  logout(c);
  return c.json({ success: true }, 200);
});

// Get current authenticated user
app.get("/api/users/me", async (c) => {
  const session = getSession(c);
  
  if (!session) {
    return c.json({ error: "Não autenticado" }, 401);
  }

  const user = await c.env.DB
    .prepare("SELECT id, email, full_name, company_id, role FROM users WHERE id = ?")
    .bind(session.userId)
    .first();

  return c.json(user);
});

// ==========================================
// HELPER FUNCTION TO GET COMPANY ID
// ==========================================

async function getCompanyIdForUser(c: any): Promise<number | null> {
  const user = c.get("user");
  return user?.company_id || null;
}

// ==========================================
// PROTECTED DATA ENDPOINTS
// ==========================================

// Dashboard endpoint
app.get("/api/dashboard", authMiddleware, async (c) => {
  const companyId = await getCompanyIdForUser(c);
  
  if (!companyId) {
    return c.json({ error: "Usuário não associado a uma empresa" }, 403);
  }

  const currentMonth = new Date().toISOString().slice(0, 7);
  const previousMonth = new Date(new Date().setMonth(new Date().getMonth() - 1))
    .toISOString()
    .slice(0, 7);
  const currentYear = new Date().getFullYear().toString();

  const monthlyResult = await c.env.DB
    .prepare(
      `SELECT COALESCE(SUM(actual_weight), 0) as total 
       FROM collections 
       WHERE company_id = ? AND strftime('%Y-%m', completed_date) = ? AND status = 'completed'`
    )
    .bind(companyId, currentMonth)
    .first<{ total: number }>();

  const previousMonthResult = await c.env.DB
    .prepare(
      `SELECT COALESCE(SUM(actual_weight), 0) as total 
       FROM collections 
       WHERE company_id = ? AND strftime('%Y-%m', completed_date) = ? AND status = 'completed'`
    )
    .bind(companyId, previousMonth)
    .first<{ total: number }>();

  const yearlyResult = await c.env.DB
    .prepare(
      `SELECT COALESCE(SUM(actual_weight), 0) as total 
       FROM collections 
       WHERE company_id = ? AND strftime('%Y', completed_date) = ? AND status = 'completed'`
    )
    .bind(companyId, currentYear)
    .first<{ total: number }>();

  const stats: DashboardStats = {
    monthlyCollected: monthlyResult?.total || 0,
    yearlyCollected: yearlyResult?.total || 0,
    recycledPercentage: 75,
    co2Avoided: (yearlyResult?.total || 0) * 2.5,
    previousMonthCollected: previousMonthResult?.total || 0,
  };

  return c.json(stats);
});

// Collections endpoints
app.get("/api/collections", authMiddleware, async (c) => {
  const companyId = await getCompanyIdForUser(c);
  
  if (!companyId) {
    return c.json({ error: "Usuário não associado a uma empresa" }, 403);
  }

  const { results } = await c.env.DB
    .prepare("SELECT * FROM collections WHERE company_id = ? ORDER BY scheduled_date DESC")
    .bind(companyId)
    .all<Collection>();

  return c.json(results);
});

app.get("/api/collections/:id/timeline", authMiddleware, async (c) => {
  const companyId = await getCompanyIdForUser(c);
  
  if (!companyId) {
    return c.json({ error: "Usuário não associado a uma empresa" }, 403);
  }

  const collectionId = c.req.param("id");

  const collection = await c.env.DB
    .prepare("SELECT * FROM collections WHERE id = ? AND company_id = ?")
    .bind(collectionId, companyId)
    .first<Collection>();

  if (!collection) {
    return c.json({ error: "Coleta não encontrada" }, 404);
  }

  const { results } = await c.env.DB
    .prepare("SELECT * FROM waste_timeline WHERE collection_id = ? ORDER BY stage_date ASC")
    .bind(collectionId)
    .all<WasteTimeline>();

  return c.json(results);
});

// Invoices endpoints
app.get("/api/invoices", authMiddleware, async (c) => {
  const companyId = await getCompanyIdForUser(c);
  
  if (!companyId) {
    return c.json({ error: "Usuário não associado a uma empresa" }, 403);
  }

  const { results } = await c.env.DB
    .prepare("SELECT * FROM invoices WHERE company_id = ? ORDER BY invoice_date DESC")
    .bind(companyId)
    .all<Invoice>();

  return c.json(results);
});

// MTRs endpoints
app.get("/api/mtrs", authMiddleware, async (c) => {
  const companyId = await getCompanyIdForUser(c);
  
  if (!companyId) {
    return c.json({ error: "Usuário não associado a uma empresa" }, 403);
  }

  const { results } = await c.env.DB
    .prepare("SELECT * FROM mtrs WHERE company_id = ? ORDER BY issue_date DESC")
    .bind(companyId)
    .all<MTR>();

  return c.json(results);
});

// CDFs endpoints
app.get("/api/cdfs", authMiddleware, async (c) => {
  const companyId = await getCompanyIdForUser(c);
  
  if (!companyId) {
    return c.json({ error: "Usuário não associado a uma empresa" }, 403);
  }

  const { results } = await c.env.DB
    .prepare("SELECT * FROM cdfs WHERE company_id = ? ORDER BY issue_date DESC")
    .bind(companyId)
    .all<CDF>();

  return c.json(results);
});

// Documents endpoints
app.get("/api/documents", authMiddleware, async (c) => {
  const { results } = await c.env.DB
    .prepare("SELECT * FROM documents WHERE is_active = 1 ORDER BY document_type, document_name")
    .all<Document>();

  return c.json(results);
});

// Support tickets endpoints
app.get("/api/support/tickets", authMiddleware, async (c) => {
  const companyId = await getCompanyIdForUser(c);
  
  if (!companyId) {
    return c.json({ error: "Usuário não associado a uma empresa" }, 403);
  }

  const { results } = await c.env.DB
    .prepare("SELECT * FROM support_tickets WHERE company_id = ? ORDER BY created_at DESC")
    .bind(companyId)
    .all<SupportTicket>();

  return c.json(results);
});

app.post("/api/support/tickets", authMiddleware, async (c) => {
  const companyId = await getCompanyIdForUser(c);
  const user = c.get("user");
  
  if (!companyId) {
    return c.json({ error: "Usuário não associado a uma empresa" }, 403);
  }

  const body = await c.req.json();
  const validated = CreateSupportTicketSchema.parse(body);

  const ticketNumber = `TKT-${Date.now()}`;
  const userId = user?.id || 0;

  const result = await c.env.DB
    .prepare(
      `INSERT INTO support_tickets 
       (company_id, user_id, ticket_number, category, subject, message, status, priority, created_at, updated_at)
       VALUES (?, ?, ?, ?, ?, ?, 'open', ?, datetime('now'), datetime('now'))`
    )
    .bind(
      companyId,
      userId,
      ticketNumber,
      validated.category,
      validated.subject,
      validated.message,
      validated.priority || "medium"
    )
    .run();

  const ticket = await c.env.DB
    .prepare("SELECT * FROM support_tickets WHERE id = ?")
    .bind(result.meta.last_row_id)
    .first<SupportTicket>();

  return c.json(ticket, 201);
});

// Company profile endpoint
app.get("/api/company", authMiddleware, async (c) => {
  const companyId = await getCompanyIdForUser(c);
  
  if (!companyId) {
    return c.json({ error: "Usuário não associado a uma empresa" }, 403);
  }

  const company = await c.env.DB
    .prepare("SELECT * FROM companies WHERE id = ?")
    .bind(companyId)
    .first<Company>();
  
  if (!company) {
    return c.json({ error: "Empresa não encontrada" }, 404);
  }

  return c.json(company);
});

export default app;
