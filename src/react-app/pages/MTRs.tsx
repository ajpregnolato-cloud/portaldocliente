import { useEffect, useState } from "react";
import { format } from "date-fns";
import { ptBR } from "date-fns/locale";
import { ClipboardList, Download, ExternalLink, Calendar, Search, X } from "lucide-react";
import type { MTR } from "@/shared/types";

export default function MTRs() {
  const [mtrs, setMtrs] = useState<MTR[]>([]);
  const [loading, setLoading] = useState(true);
  const [showSearchModal, setShowSearchModal] = useState(false);

  useEffect(() => {
    fetch("/api/mtrs", {
      credentials: "include",
    })
      .then((res) => {
        if (!res.ok) {
          throw new Error(`HTTP error! status: ${res.status}`);
        }
        return res.json();
      })
      .then((data) => {
        if (Array.isArray(data)) {
          setMtrs(data);
        } else {
          console.error("Invalid data format received:", data);
          setMtrs([]);
        }
        setLoading(false);
      })
      .catch((error) => {
        console.error("Failed to fetch MTRs:", error);
        setMtrs([]);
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

  const getSystemBadge = (system: string) => {
    switch (system) {
      case "SIGOR":
        return "bg-blue-100 text-blue-800";
      case "SINIR":
        return "bg-purple-100 text-purple-800";
      default:
        return "bg-gray-100 text-gray-800";
    }
  };

  return (
    <div>
      <div className="mb-8 flex flex-col md:flex-row md:items-center md:justify-between gap-4">
        <div>
          <h1 className="text-3xl font-bold text-gray-900">MTRs</h1>
          <p className="text-gray-500 mt-1">
            Manifestos de Transporte de Resíduos (SIGOR/SINIR)
          </p>
        </div>
        <button
          onClick={() => setShowSearchModal(true)}
          className="inline-flex items-center gap-2 px-6 py-3 bg-emerald-600 text-white rounded-lg hover:bg-emerald-700 transition-colors shadow-sm"
        >
          <Search className="w-5 h-5" />
          Pesquisa Online de CDFs
        </button>
      </div>

      {mtrs.length === 0 ? (
        <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-12 text-center">
          <ClipboardList className="w-12 h-12 text-gray-400 mx-auto mb-4" />
          <p className="text-gray-500">Nenhum MTR encontrado</p>
        </div>
      ) : (
        <div className="grid grid-cols-1 gap-4">
          {mtrs.map((mtr) => (
            <div
              key={mtr.id}
              className="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover:shadow-md transition-shadow"
            >
              <div className="flex flex-col md:flex-row md:items-center md:justify-between gap-4">
                <div className="flex-1">
                  <div className="flex items-center gap-3 mb-3">
                    <ClipboardList className="w-5 h-5 text-gray-400" />
                    <span className="text-lg font-semibold text-gray-900">
                      {mtr.mtr_number}
                    </span>
                    <span
                      className={`px-3 py-1 rounded-full text-xs font-medium ${getSystemBadge(
                        mtr.system
                      )}`}
                    >
                      {mtr.system}
                    </span>
                  </div>

                  <div className="grid grid-cols-1 md:grid-cols-2 gap-3 text-sm">
                    <div>
                      <span className="text-gray-500">Tipo de Resíduo:</span>
                      <p className="font-medium text-gray-900">{mtr.waste_type}</p>
                    </div>

                    {mtr.issue_date && (
                      <div className="flex items-center gap-2 text-gray-600">
                        <Calendar className="w-4 h-4" />
                        <span>
                          Emitido em{" "}
                          {format(new Date(mtr.issue_date), "dd/MM/yyyy", {
                            locale: ptBR,
                          })}
                        </span>
                      </div>
                    )}

                    {mtr.destination_status && (
                      <div>
                        <span className="text-gray-500">Status:</span>
                        <p className="font-medium text-gray-900">
                          {mtr.destination_status}
                        </p>
                      </div>
                    )}
                  </div>
                </div>

                <div className="flex flex-col gap-2">
                  {mtr.pdf_url && (
                    <a
                      href={mtr.pdf_url}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="inline-flex items-center justify-center gap-2 px-4 py-2 bg-emerald-600 text-white rounded-lg hover:bg-emerald-700 transition-colors"
                    >
                      <Download className="w-4 h-4" />
                      Download PDF
                    </a>
                  )}

                  {mtr.consultation_url && (
                    <a
                      href={mtr.consultation_url}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="inline-flex items-center justify-center gap-2 px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors"
                    >
                      <ExternalLink className="w-4 h-4" />
                      Consultar Online
                    </a>
                  )}
                </div>
              </div>
            </div>
          ))}
        </div>
      )}

      {/* Search Modal */}
      {showSearchModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black bg-opacity-50 p-4">
          <div className="bg-white rounded-2xl shadow-2xl max-w-md w-full p-8 relative">
            <button
              onClick={() => setShowSearchModal(false)}
              className="absolute top-4 right-4 p-2 rounded-lg hover:bg-gray-100 transition-colors"
            >
              <X className="w-5 h-5 text-gray-500" />
            </button>

            <div className="text-center mb-8">
              <div className="w-16 h-16 bg-emerald-100 rounded-full flex items-center justify-center mx-auto mb-4">
                <Search className="w-8 h-8 text-emerald-600" />
              </div>
              <h2 className="text-2xl font-bold text-gray-900 mb-2">
                Pesquisa Online de CDFs
              </h2>
              <p className="text-gray-500">
                Escolha o sistema para consultar
              </p>
            </div>

            <div className="space-y-4">
              <a
                href="https://sigor.mma.gov.br/"
                target="_blank"
                rel="noopener noreferrer"
                className="flex items-center justify-between p-4 bg-blue-50 hover:bg-blue-100 border-2 border-blue-200 rounded-xl transition-all group"
              >
                <div className="flex items-center gap-3">
                  <div className="w-12 h-12 bg-blue-600 rounded-lg flex items-center justify-center">
                    <ClipboardList className="w-6 h-6 text-white" />
                  </div>
                  <div className="text-left">
                    <h3 className="font-bold text-gray-900 text-lg">SIGOR</h3>
                    <p className="text-sm text-gray-600">Sistema Estadual</p>
                  </div>
                </div>
                <ExternalLink className="w-5 h-5 text-blue-600 group-hover:translate-x-1 transition-transform" />
              </a>

              <a
                href="https://sinir.gov.br/"
                target="_blank"
                rel="noopener noreferrer"
                className="flex items-center justify-between p-4 bg-purple-50 hover:bg-purple-100 border-2 border-purple-200 rounded-xl transition-all group"
              >
                <div className="flex items-center gap-3">
                  <div className="w-12 h-12 bg-purple-600 rounded-lg flex items-center justify-center">
                    <ClipboardList className="w-6 h-6 text-white" />
                  </div>
                  <div className="text-left">
                    <h3 className="font-bold text-gray-900 text-lg">SINIR</h3>
                    <p className="text-sm text-gray-600">Sistema Nacional</p>
                  </div>
                </div>
                <ExternalLink className="w-5 h-5 text-purple-600 group-hover:translate-x-1 transition-transform" />
              </a>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
