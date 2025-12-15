import { useEffect, useState } from "react";
import { format } from "date-fns";
import { ptBR } from "date-fns/locale";
import { Award, Download, Calendar, Building2, QrCode } from "lucide-react";
import { QRCodeSVG } from "qrcode.react";
import type { CDF, Collection, Company } from "@/shared/types";
import REDocumentModal from "@/react-app/components/REDocumentModal";

export default function CDFs() {
  const [cdfs, setCdfs] = useState<CDF[]>([]);
  const [loading, setLoading] = useState(true);
  const [selectedCdf, setSelectedCdf] = useState<CDF | null>(null);
  const [collections, setCollections] = useState<Collection[]>([]);
  const [company, setCompany] = useState<Company | null>(null);
  const [showQR, setShowQR] = useState<number | null>(null);

  useEffect(() => {
    Promise.all([
      fetch("/api/cdfs", { credentials: "include" }).then((res) => {
        if (!res.ok) throw new Error(`HTTP error! status: ${res.status}`);
        return res.json();
      }),
      fetch("/api/collections", { credentials: "include" }).then((res) => {
        if (!res.ok) throw new Error(`HTTP error! status: ${res.status}`);
        return res.json();
      }),
      fetch("/api/company", { credentials: "include" }).then((res) => {
        if (!res.ok) throw new Error(`HTTP error! status: ${res.status}`);
        return res.json();
      }),
    ])
      .then(([cdfsData, collectionsData, companyData]) => {
        setCdfs(Array.isArray(cdfsData) ? cdfsData : []);
        setCollections(Array.isArray(collectionsData) ? collectionsData : []);
        setCompany(companyData);
        setLoading(false);
      })
      .catch((error) => {
        console.error("Failed to fetch data:", error);
        setCdfs([]);
        setCollections([]);
        setLoading(false);
      });
  }, []);

  const handleOpenDocument = (cdf: CDF) => {
    setSelectedCdf(cdf);
  };

  const getRelatedCollection = (cdf: CDF): Collection | null => {
    // Try to find a collection that matches this CDF
    // For demo purposes, we'll match by waste type and approximate date
    return (
      collections.find(
        (c) =>
          c.waste_type === cdf.waste_type &&
          c.status === "completed" &&
          new Date(c.completed_date || c.scheduled_date) <= new Date(cdf.issue_date)
      ) || null
    );
  };

  if (loading) {
    return (
      <div className="flex items-center justify-center py-12">
        <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-emerald-600"></div>
      </div>
    );
  }

  return (
    <div>
      <div className="mb-8">
        <h1 className="text-3xl font-bold text-gray-900">Classificações</h1>
        <p className="text-gray-500 mt-1">Certificados de Destinação Final</p>
      </div>

      {cdfs.length === 0 ? (
        <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-12 text-center">
          <Award className="w-12 h-12 text-gray-400 mx-auto mb-4" />
          <p className="text-gray-500">Nenhuma classificação encontrada</p>
        </div>
      ) : (
        <div className="grid grid-cols-1 gap-4">
          {cdfs.map((cdf) => (
            <div
              key={cdf.id}
              className="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover:shadow-md transition-shadow"
            >
              <div className="flex flex-col md:flex-row md:items-center md:justify-between gap-4">
                <div className="flex-1">
                  <div className="flex items-center gap-3 mb-3">
                    <Award className="w-5 h-5 text-emerald-600" />
                    <span className="text-lg font-semibold text-gray-900">
                      {cdf.certificate_number}
                    </span>
                  </div>

                  <div className="grid grid-cols-1 md:grid-cols-2 gap-3 text-sm">
                    <div>
                      <span className="text-gray-500">Tipo de Resíduo:</span>
                      <p className="font-medium text-gray-900">{cdf.waste_type}</p>
                    </div>

                    <div className="flex items-center gap-2 text-gray-600">
                      <Building2 className="w-4 h-4" />
                      <div>
                        <span className="text-gray-500">Destinador:</span>
                        <p className="font-medium text-gray-900">
                          {cdf.destination_company}
                        </p>
                      </div>
                    </div>

                    <div className="flex items-center gap-2 text-gray-600">
                      <Calendar className="w-4 h-4" />
                      <span>
                        Emitido em{" "}
                        {format(new Date(cdf.issue_date), "dd/MM/yyyy", {
                          locale: ptBR,
                        })}
                      </span>
                    </div>
                  </div>
                </div>

                <div className="flex flex-col sm:flex-row gap-2">
                  {/* QR Code Button */}
                  <div className="relative">
                    <button
                      onClick={() => setShowQR(showQR === cdf.id ? null : cdf.id)}
                      className="inline-flex items-center gap-2 px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors"
                    >
                      <QrCode className="w-4 h-4" />
                      QR Code
                    </button>
                    
                    {showQR === cdf.id && (
                      <div className="absolute right-0 mt-2 p-4 bg-white rounded-xl shadow-xl border-2 border-blue-600 z-10">
                        <div
                          className="cursor-pointer transition-transform hover:scale-105"
                          onClick={() => handleOpenDocument(cdf)}
                          title="Clique para ver o documento completo"
                        >
                          <QRCodeSVG
                            value={`https://cuw6smxgnefsa.mocha.app/cdfs/${cdf.id}`}
                            size={120}
                            level="H"
                            includeMargin={true}
                          />
                        </div>
                        <p className="text-xs text-center text-gray-600 mt-2">
                          Clique para ampliar
                        </p>
                      </div>
                    )}
                  </div>

                  {/* PDF Download */}
                  {cdf.pdf_url ? (
                    <a
                      href={cdf.pdf_url}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="inline-flex items-center gap-2 px-4 py-2 bg-emerald-600 text-white rounded-lg hover:bg-emerald-700 transition-colors"
                    >
                      <Download className="w-4 h-4" />
                      Download PDF
                    </a>
                  ) : (
                    <span className="text-sm text-gray-400 self-center">
                      PDF indisponível
                    </span>
                  )}
                </div>
              </div>
            </div>
          ))}
        </div>
      )}

      {/* RE Document Modal */}
      {selectedCdf && (
        <REDocumentModal
          cdf={selectedCdf}
          collection={getRelatedCollection(selectedCdf)}
          company={company}
          onClose={() => setSelectedCdf(null)}
        />
      )}
    </div>
  );
}
