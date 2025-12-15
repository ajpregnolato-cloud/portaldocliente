import { useEffect, useState } from "react";
import { Building2, MapPin, Phone, Mail, FileText } from "lucide-react";
import type { Company } from "@/shared/types";

export default function CompanyPage() {
  const [company, setCompany] = useState<Company | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    fetch("/api/company", {
      credentials: "include",
    })
      .then((res) => {
        if (!res.ok) {
          throw new Error(`HTTP error! status: ${res.status}`);
        }
        return res.json();
      })
      .then((data) => {
        setCompany(data);
        setLoading(false);
      })
      .catch((error) => {
        console.error("Failed to fetch company:", error);
        setLoading(false);
      });
  }, []);

  if (loading) {
    return (
      <div className="flex items-center justify-center py-12">
        <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-emerald-600"></div>
      </div>
    );
  }

  if (!company) {
    return (
      <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-12 text-center">
        <Building2 className="w-12 h-12 text-gray-400 mx-auto mb-4" />
        <p className="text-gray-500">Empresa não encontrada</p>
      </div>
    );
  }

  return (
    <div>
      <div className="mb-8">
        <h1 className="text-3xl font-bold text-gray-900">Perfil da Empresa</h1>
        <p className="text-gray-500 mt-1">Informações cadastrais e contato</p>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        {/* Main Info */}
        <div className="lg:col-span-2 bg-white rounded-xl shadow-sm border border-gray-200 p-6">
          <div className="flex items-center gap-4 mb-6">
            <div className="p-4 bg-emerald-100 rounded-lg">
              <Building2 className="w-8 h-8 text-emerald-600" />
            </div>
            <div>
              <h2 className="text-2xl font-bold text-gray-900">
                {company.company_name}
              </h2>
              {company.trade_name && (
                <p className="text-gray-600">{company.trade_name}</p>
              )}
            </div>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label className="block text-sm font-medium text-gray-500 mb-1">
                CNPJ
              </label>
              <div className="flex items-center gap-2">
                <FileText className="w-4 h-4 text-gray-400" />
                <p className="text-gray-900 font-mono">{company.cnpj}</p>
              </div>
            </div>

            {company.email && (
              <div>
                <label className="block text-sm font-medium text-gray-500 mb-1">
                  Email
                </label>
                <div className="flex items-center gap-2">
                  <Mail className="w-4 h-4 text-gray-400" />
                  <p className="text-gray-900">{company.email}</p>
                </div>
              </div>
            )}

            {company.phone && (
              <div>
                <label className="block text-sm font-medium text-gray-500 mb-1">
                  Telefone
                </label>
                <div className="flex items-center gap-2">
                  <Phone className="w-4 h-4 text-gray-400" />
                  <p className="text-gray-900">{company.phone}</p>
                </div>
              </div>
            )}

            {company.address && (
              <div className="md:col-span-2">
                <label className="block text-sm font-medium text-gray-500 mb-1">
                  Endereço
                </label>
                <div className="flex items-start gap-2">
                  <MapPin className="w-4 h-4 text-gray-400 mt-1" />
                  <div className="text-gray-900">
                    <p>{company.address}</p>
                    {company.city && company.state && (
                      <p>
                        {company.city} - {company.state}
                      </p>
                    )}
                    {company.postal_code && <p>CEP: {company.postal_code}</p>}
                  </div>
                </div>
              </div>
            )}
          </div>
        </div>

        {/* Status Card */}
        <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
          <h3 className="text-lg font-semibold text-gray-900 mb-4">Status</h3>
          <div className="space-y-4">
            <div>
              <label className="block text-sm font-medium text-gray-500 mb-1">
                Cadastro
              </label>
              <div
                className={`inline-flex items-center px-3 py-1 rounded-full text-sm font-medium ${
                  company.is_active
                    ? "bg-green-100 text-green-800"
                    : "bg-red-100 text-red-800"
                }`}
              >
                {company.is_active ? "Ativo" : "Inativo"}
              </div>
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-500 mb-1">
                Cliente desde
              </label>
              <p className="text-gray-900">
                {new Date(company.created_at).toLocaleDateString("pt-BR")}
              </p>
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-500 mb-1">
                Última atualização
              </label>
              <p className="text-gray-900">
                {new Date(company.updated_at).toLocaleDateString("pt-BR")}
              </p>
            </div>
          </div>
        </div>
      </div>

      {/* Info Box */}
      <div className="mt-6 bg-blue-50 border border-blue-200 rounded-xl p-6">
        <h3 className="text-lg font-semibold text-blue-900 mb-2">
          Precisa atualizar seus dados?
        </h3>
        <p className="text-blue-800 mb-4">
          Entre em contato com nossa equipe através da página de Suporte para
          solicitar alterações nos dados cadastrais da sua empresa.
        </p>
      </div>
    </div>
  );
}
