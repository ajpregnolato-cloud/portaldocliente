import { useEffect, useState } from "react";
import { format } from "date-fns";
import { ptBR } from "date-fns/locale";
import { FolderOpen, Download, Calendar, FileCheck } from "lucide-react";
import type { Document } from "@/shared/types";

export default function Documents() {
  const [documents, setDocuments] = useState<Document[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    fetch("/api/documents", {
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
          setDocuments(data);
        } else {
          console.error("Invalid data format received:", data);
          setDocuments([]);
        }
        setLoading(false);
      })
      .catch((error) => {
        console.error("Failed to fetch documents:", error);
        setDocuments([]);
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

  const groupedDocuments = documents.reduce((acc, doc) => {
    if (!acc[doc.document_type]) {
      acc[doc.document_type] = [];
    }
    acc[doc.document_type].push(doc);
    return acc;
  }, {} as Record<string, Document[]>);

  const getDocumentTypeLabel = (type: string) => {
    const labels: Record<string, string> = {
      license: "Licenças Ambientais",
      cadri: "CADRI",
      certification: "Certificações",
      safety: "Segurança do Trabalho",
      policy: "Políticas e Procedimentos",
      manual: "Manuais",
      other: "Outros",
    };
    return labels[type] || type;
  };

  return (
    <div>
      <div className="mb-8">
        <h1 className="text-3xl font-bold text-gray-900">Documentos e Licenças</h1>
        <p className="text-gray-500 mt-1">
          Acesse documentação da Supply Service
        </p>
      </div>

      {documents.length === 0 ? (
        <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-12 text-center">
          <FolderOpen className="w-12 h-12 text-gray-400 mx-auto mb-4" />
          <p className="text-gray-500">Nenhum documento disponível</p>
        </div>
      ) : (
        <div className="space-y-6">
          {Object.entries(groupedDocuments).map(([type, docs]) => (
            <div key={type} className="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
              <div className="bg-gray-50 px-6 py-4 border-b border-gray-200">
                <h2 className="text-lg font-semibold text-gray-900">
                  {getDocumentTypeLabel(type)}
                </h2>
              </div>

              <div className="divide-y divide-gray-200">
                {docs.map((doc) => (
                  <div
                    key={doc.id}
                    className="p-6 hover:bg-gray-50 transition-colors"
                  >
                    <div className="flex flex-col md:flex-row md:items-center md:justify-between gap-4">
                      <div className="flex-1">
                        <div className="flex items-center gap-3 mb-2">
                          <FileCheck className="w-5 h-5 text-emerald-600" />
                          <h3 className="text-base font-medium text-gray-900">
                            {doc.document_name}
                          </h3>
                        </div>

                        {doc.expiration_date && (
                          <div className="flex items-center gap-2 text-sm text-gray-600">
                            <Calendar className="w-4 h-4" />
                            <span>
                              Validade:{" "}
                              {format(new Date(doc.expiration_date), "dd/MM/yyyy", {
                                locale: ptBR,
                              })}
                            </span>
                          </div>
                        )}
                      </div>

                      <div>
                        <a
                          href={doc.file_url}
                          target="_blank"
                          rel="noopener noreferrer"
                          className="inline-flex items-center gap-2 px-4 py-2 bg-emerald-600 text-white rounded-lg hover:bg-emerald-700 transition-colors"
                        >
                          <Download className="w-4 h-4" />
                          Download
                        </a>
                      </div>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  );
}
