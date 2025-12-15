import { X, Maximize2 } from "lucide-react";
import { QRCodeSVG } from "qrcode.react";
import { useState } from "react";
import type { CDF, Collection } from "@/shared/types";

interface REDocumentModalProps {
  cdf: CDF;
  collection: Collection | null;
  company: {
    cnpj: string;
    company_name: string;
    trade_name: string | null;
    address: string | null;
    city: string | null;
    state: string | null;
  } | null;
  onClose: () => void;
}

interface WasteItem {
  code: string;
  description: string;
  weight: number;
}

const wasteItems: WasteItem[] = [
  {
    code: "160107",
    description: "Filtros de óleo",
    weight: 125.5,
  },
  {
    code: "152102",
    description: "Absorventes, materiais filtrantes, panos de limpeza e roupas de proteção contaminados por substâncias perigosas",
    weight: 87.3,
  },
  {
    code: "191213",
    description: "Resíduos sólidos produzidos através de tratamento mecânico de resíduos contendo substâncias perigosas",
    weight: 203.8,
  },
];

export default function REDocumentModal({
  cdf,
  collection,
  company,
  onClose,
}: REDocumentModalProps) {
  const [qrZoomed, setQrZoomed] = useState(false);
  
  const totalWeight = wasteItems.reduce((sum, item) => sum + item.weight, 0);
  const documentUrl = `https://cuw6smxgnefsa.mocha.app/cdfs/${cdf.id}`;

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black bg-opacity-50">
      <div className="bg-white rounded-xl shadow-2xl max-w-4xl w-full max-h-[90vh] overflow-y-auto">
        {/* Header */}
        <div className="sticky top-0 bg-white border-b border-gray-200 px-6 py-4 flex items-center justify-between">
          <h2 className="text-2xl font-bold text-gray-900">
            Relatório de Encerramento - {cdf.certificate_number}
          </h2>
          <button
            onClick={onClose}
            className="p-2 hover:bg-gray-100 rounded-lg transition-colors"
          >
            <X className="w-6 h-6 text-gray-600" />
          </button>
        </div>

        {/* Document Content */}
        <div className="p-8">
          {/* Company Header */}
          <div className="text-center mb-8 pb-6 border-b-2 border-emerald-600">
            <h1 className="text-xl font-bold text-gray-900 mb-2">
              QUÍMICA INDUSTRIAL SUPPLY LTDA
            </h1>
            <p className="text-sm text-gray-600">CNPJ: 12.345.678/0001-90</p>
            <p className="text-sm text-gray-600">
              Rua da Indústria, 1000 - Distrito Industrial - São Paulo/SP
            </p>
            <p className="text-sm text-gray-600">
              Licença Ambiental: LA-123456/2024
            </p>
          </div>

          {/* Document Title */}
          <div className="text-center mb-6">
            <h2 className="text-2xl font-bold text-emerald-700 mb-2">
              RELATÓRIO DE ENCERRAMENTO
            </h2>
            <p className="text-lg font-semibold text-gray-700">
              {cdf.certificate_number}
            </p>
            <p className="text-sm text-gray-600 mt-1">
              Emitido em:{" "}
              {new Date(cdf.issue_date).toLocaleDateString("pt-BR", {
                day: "2-digit",
                month: "long",
                year: "numeric",
              })}
            </p>
          </div>

          {/* Generator Data */}
          <div className="mb-6 p-4 bg-gray-50 rounded-lg">
            <h3 className="font-bold text-gray-900 mb-3">DADOS DO GERADOR</h3>
            <div className="grid grid-cols-2 gap-3 text-sm">
              <div>
                <span className="text-gray-600">Razão Social:</span>
                <p className="font-semibold text-gray-900">
                  {company?.company_name || "N/A"}
                </p>
              </div>
              <div>
                <span className="text-gray-600">Nome Fantasia:</span>
                <p className="font-semibold text-gray-900">
                  {company?.trade_name || "N/A"}
                </p>
              </div>
              <div>
                <span className="text-gray-600">CNPJ:</span>
                <p className="font-semibold text-gray-900 font-mono">
                  {company?.cnpj || "N/A"}
                </p>
              </div>
              <div>
                <span className="text-gray-600">Endereço:</span>
                <p className="font-semibold text-gray-900">
                  {company?.address || "N/A"}
                </p>
              </div>
              <div className="col-span-2">
                <span className="text-gray-600">Cidade/Estado:</span>
                <p className="font-semibold text-gray-900">
                  {company?.city && company?.state
                    ? `${company.city}/${company.state}`
                    : "N/A"}
                </p>
              </div>
            </div>
          </div>

          {/* Collection Data */}
          <div className="mb-6 p-4 bg-blue-50 rounded-lg">
            <h3 className="font-bold text-gray-900 mb-3">DADOS DA COLETA</h3>
            <div className="grid grid-cols-2 gap-3 text-sm">
              <div>
                <span className="text-gray-600">Ordem de Coleta:</span>
                <p className="font-semibold text-gray-900 font-mono">
                  {collection?.collection_number || "COL-2024-001"}
                </p>
              </div>
              <div>
                <span className="text-gray-600">Data da Coleta:</span>
                <p className="font-semibold text-gray-900">
                  {collection?.completed_date
                    ? new Date(collection.completed_date).toLocaleDateString("pt-BR")
                    : "15/11/2024"}
                </p>
              </div>
              <div>
                <span className="text-gray-600">Placa do Veículo:</span>
                <p className="font-semibold text-gray-900 font-mono">
                  {collection?.vehicle_plate || "ABC-1234"}
                </p>
              </div>
              <div>
                <span className="text-gray-600">Motorista:</span>
                <p className="font-semibold text-gray-900">
                  {collection?.driver_name || "João da Silva"}
                </p>
              </div>
              <div className="col-span-2">
                <span className="text-gray-600">Número do MTR:</span>
                <p className="font-semibold text-gray-900 font-mono">
                  MTR-SP-2024-{cdf.id.toString().padStart(6, "0")}
                </p>
              </div>
            </div>
          </div>

          {/* Waste Details */}
          <div className="mb-6">
            <h3 className="font-bold text-gray-900 mb-3">
              RESÍDUOS COLETADOS E DESTINADOS
            </h3>
            <div className="border border-gray-300 rounded-lg overflow-hidden">
              <table className="w-full text-sm">
                <thead className="bg-emerald-600 text-white">
                  <tr>
                    <th className="px-4 py-3 text-left">Código IBAMA</th>
                    <th className="px-4 py-3 text-left">Descrição</th>
                    <th className="px-4 py-3 text-right">Peso (kg)</th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-gray-200">
                  {wasteItems.map((item) => (
                    <tr key={item.code} className="hover:bg-gray-50">
                      <td className="px-4 py-3 font-mono font-semibold">
                        {item.code}
                      </td>
                      <td className="px-4 py-3">{item.description}</td>
                      <td className="px-4 py-3 text-right font-semibold">
                        {item.weight.toFixed(2)}
                      </td>
                    </tr>
                  ))}
                  <tr className="bg-emerald-50 font-bold">
                    <td className="px-4 py-3" colSpan={2}>
                      PESO TOTAL
                    </td>
                    <td className="px-4 py-3 text-right text-emerald-700">
                      {totalWeight.toFixed(2)} kg
                    </td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>

          {/* Destination */}
          <div className="mb-6 p-4 bg-emerald-50 rounded-lg">
            <h3 className="font-bold text-gray-900 mb-3">DESTINAÇÃO FINAL</h3>
            <div className="text-sm">
              <p className="mb-2">
                <span className="text-gray-600">Tipo de Destinação:</span>{" "}
                <span className="font-semibold text-gray-900">
                  Triagem com Armazenamento
                </span>
              </p>
              <p className="mb-2">
                <span className="text-gray-600">Destinador:</span>{" "}
                <span className="font-semibold text-gray-900">
                  Química Industrial Supply Ltda
                </span>
              </p>
              <p>
                <span className="text-gray-600">CNPJ Destinador:</span>{" "}
                <span className="font-semibold text-gray-900 font-mono">
                  12.345.678/0001-90
                </span>
              </p>
            </div>
          </div>

          {/* QR Code Section */}
          <div className="text-center p-6 bg-gray-50 rounded-lg">
            <h3 className="font-bold text-gray-900 mb-4">
              AUTENTICIDADE DO DOCUMENTO
            </h3>
            <p className="text-sm text-gray-600 mb-4">
              Escaneie o código QR para verificar este documento no portal
            </p>
            <div className="flex justify-center mb-4">
              <div
                className="cursor-pointer transition-transform hover:scale-105"
                onClick={() => setQrZoomed(true)}
              >
                <QRCodeSVG
                  value={documentUrl}
                  size={150}
                  level="H"
                  includeMargin={true}
                />
              </div>
            </div>
            <button
              onClick={() => setQrZoomed(true)}
              className="inline-flex items-center gap-2 px-4 py-2 bg-emerald-600 text-white rounded-lg hover:bg-emerald-700 transition-colors text-sm"
            >
              <Maximize2 className="w-4 h-4" />
              Ampliar QR Code
            </button>
            <p className="text-xs text-gray-500 mt-4">
              Documento autêntico - Acesso restrito com login de cliente
            </p>
          </div>

          {/* Footer */}
          <div className="mt-8 pt-6 border-t border-gray-300 text-center text-xs text-gray-500">
            <p className="mb-2">
              Este documento é válido apenas com a assinatura digital e pode ser
              verificado através do QR Code acima
            </p>
            <p>
              Química Industrial Supply Ltda - Licença Ambiental LA-123456/2024
            </p>
            <p className="mt-2">
              Documento gerado em{" "}
              {new Date().toLocaleString("pt-BR", {
                day: "2-digit",
                month: "2-digit",
                year: "numeric",
                hour: "2-digit",
                minute: "2-digit",
              })}
            </p>
          </div>
        </div>
      </div>

      {/* Zoomed QR Code Modal */}
      {qrZoomed && (
        <div
          className="fixed inset-0 z-[60] flex items-center justify-center p-4 bg-black bg-opacity-75"
          onClick={() => setQrZoomed(false)}
        >
          <div className="bg-white p-8 rounded-xl shadow-2xl">
            <QRCodeSVG
              value={documentUrl}
              size={400}
              level="H"
              includeMargin={true}
            />
            <p className="text-center mt-4 text-sm text-gray-600">
              Clique para fechar
            </p>
          </div>
        </div>
      )}
    </div>
  );
}
