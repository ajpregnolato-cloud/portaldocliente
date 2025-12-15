import z from "zod";

// User and Company Types
export const CompanySchema = z.object({
  id: z.number(),
  cnpj: z.string(),
  company_name: z.string(),
  trade_name: z.string().nullable(),
  address: z.string().nullable(),
  city: z.string().nullable(),
  state: z.string().nullable(),
  postal_code: z.string().nullable(),
  phone: z.string().nullable(),
  email: z.string().nullable(),
  is_active: z.number(),
  created_at: z.string(),
  updated_at: z.string(),
});

export type Company = z.infer<typeof CompanySchema>;

// Collection Types
export const CollectionSchema = z.object({
  id: z.number(),
  company_id: z.number(),
  collection_number: z.string(),
  scheduled_date: z.string(),
  completed_date: z.string().nullable(),
  status: z.string(),
  waste_type: z.string(),
  estimated_weight: z.number().nullable(),
  actual_weight: z.number().nullable(),
  driver_name: z.string().nullable(),
  vehicle_plate: z.string().nullable(),
  notes: z.string().nullable(),
  created_at: z.string(),
  updated_at: z.string(),
});

export type Collection = z.infer<typeof CollectionSchema>;

// Invoice Types
export const InvoiceSchema = z.object({
  id: z.number(),
  company_id: z.number(),
  invoice_number: z.string(),
  invoice_date: z.string(),
  total_weight: z.number().nullable(),
  total_value: z.number().nullable(),
  pdf_url: z.string().nullable(),
  boleto_url: z.string().nullable(),
  boleto_second_copy_url: z.string().nullable(),
  status: z.string(),
  created_at: z.string(),
  updated_at: z.string(),
});

export type Invoice = z.infer<typeof InvoiceSchema>;

// MTR Types
export const MTRSchema = z.object({
  id: z.number(),
  company_id: z.number(),
  mtr_number: z.string(),
  system: z.string(),
  waste_type: z.string(),
  destination_status: z.string().nullable(),
  pdf_url: z.string().nullable(),
  consultation_url: z.string().nullable(),
  issue_date: z.string().nullable(),
  created_at: z.string(),
  updated_at: z.string(),
});

export type MTR = z.infer<typeof MTRSchema>;

// CDF Types
export const CDFSchema = z.object({
  id: z.number(),
  company_id: z.number(),
  certificate_number: z.string(),
  waste_type: z.string(),
  destination_company: z.string(),
  issue_date: z.string(),
  pdf_url: z.string().nullable(),
  process_id: z.number().nullable(),
  created_at: z.string(),
  updated_at: z.string(),
});

export type CDF = z.infer<typeof CDFSchema>;

// Waste Timeline Types
export const WasteTimelineSchema = z.object({
  id: z.number(),
  collection_id: z.number(),
  stage: z.string(),
  stage_date: z.string(),
  responsible: z.string().nullable(),
  notes: z.string().nullable(),
  attachments: z.string().nullable(),
  created_at: z.string(),
  updated_at: z.string(),
});

export type WasteTimeline = z.infer<typeof WasteTimelineSchema>;

// Document Types
export const DocumentSchema = z.object({
  id: z.number(),
  document_type: z.string(),
  document_name: z.string(),
  file_url: z.string(),
  expiration_date: z.string().nullable(),
  is_active: z.number(),
  created_at: z.string(),
  updated_at: z.string(),
});

export type Document = z.infer<typeof DocumentSchema>;

// Support Ticket Types
export const SupportTicketSchema = z.object({
  id: z.number(),
  company_id: z.number(),
  user_id: z.number(),
  ticket_number: z.string(),
  category: z.string(),
  subject: z.string(),
  message: z.string(),
  status: z.string(),
  priority: z.string().nullable(),
  created_at: z.string(),
  updated_at: z.string(),
});

export type SupportTicket = z.infer<typeof SupportTicketSchema>;

// Dashboard Data Types
export interface DashboardStats {
  monthlyCollected: number;
  yearlyCollected: number;
  recycledPercentage: number;
  co2Avoided: number;
  previousMonthCollected: number;
}

// API Request Schemas
export const CreateSupportTicketSchema = z.object({
  category: z.enum(["operational", "financial", "environmental", "commercial"]),
  subject: z.string().min(1),
  message: z.string().min(1),
  priority: z.enum(["low", "medium", "high"]).optional(),
});

export type CreateSupportTicketRequest = z.infer<typeof CreateSupportTicketSchema>;
