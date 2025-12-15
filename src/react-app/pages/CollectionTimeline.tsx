import { useEffect, useState } from "react";
import { useParams, Link } from "react-router";
import { format } from "date-fns";
import { ptBR } from "date-fns/locale";
import { ArrowLeft, CheckCircle2, Circle } from "lucide-react";
import type { WasteTimeline } from "@/shared/types";

export default function CollectionTimeline() {
  const { id } = useParams<{ id: string }>();
  const [timeline, setTimeline] = useState<WasteTimeline[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    if (id) {
      fetch(`/api/collections/${id}/timeline`, {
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
            setTimeline(data);
          } else {
            console.error("Invalid data format received:", data);
            setTimeline([]);
          }
          setLoading(false);
        })
        .catch((error) => {
          console.error("Failed to fetch timeline:", error);
          setTimeline([]);
          setLoading(false);
        });
    }
  }, [id]);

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
        <Link
          to="/collections"
          className="inline-flex items-center gap-2 text-emerald-600 hover:text-emerald-700 mb-4"
        >
          <ArrowLeft className="w-4 h-4" />
          Voltar para Coletas
        </Link>
        <h1 className="text-3xl font-bold text-gray-900">
          Rastreabilidade do Resíduo
        </h1>
        <p className="text-gray-500 mt-1">
          Linha do tempo completa do processo
        </p>
      </div>

      {timeline.length === 0 ? (
        <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-12 text-center">
          <p className="text-gray-500">Nenhum evento registrado ainda</p>
        </div>
      ) : (
        <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
          <div className="relative">
            {/* Timeline line */}
            <div className="absolute left-6 top-0 bottom-0 w-0.5 bg-gray-200"></div>

            {/* Timeline events */}
            <div className="space-y-8">
              {timeline.map((event, index) => (
                <div key={event.id} className="relative flex gap-6">
                  {/* Timeline dot */}
                  <div className="relative z-10">
                    <div className="flex items-center justify-center w-12 h-12 bg-white border-2 border-emerald-600 rounded-full">
                      <CheckCircle2 className="w-6 h-6 text-emerald-600" />
                    </div>
                  </div>

                  {/* Event content */}
                  <div className="flex-1 pb-8">
                    <div className="bg-gray-50 rounded-lg p-4 border border-gray-200">
                      <div className="flex items-start justify-between mb-2">
                        <h3 className="text-lg font-semibold text-gray-900">
                          {event.stage}
                        </h3>
                        <span className="text-sm text-gray-500">
                          {format(new Date(event.stage_date), "dd/MM/yyyy HH:mm", {
                            locale: ptBR,
                          })}
                        </span>
                      </div>

                      {event.responsible && (
                        <p className="text-sm text-gray-600 mb-2">
                          <span className="font-medium">Responsável:</span>{" "}
                          {event.responsible}
                        </p>
                      )}

                      {event.notes && (
                        <p className="text-sm text-gray-600">{event.notes}</p>
                      )}

                      {event.attachments && (
                        <div className="mt-3">
                          <p className="text-sm font-medium text-gray-700 mb-2">
                            Anexos:
                          </p>
                          <div className="flex flex-wrap gap-2">
                            {JSON.parse(event.attachments).map(
                              (attachment: string, i: number) => (
                                <a
                                  key={i}
                                  href={attachment}
                                  target="_blank"
                                  rel="noopener noreferrer"
                                  className="text-sm text-emerald-600 hover:text-emerald-700 underline"
                                >
                                  Arquivo {i + 1}
                                </a>
                              )
                            )}
                          </div>
                        </div>
                      )}
                    </div>
                  </div>
                </div>
              ))}
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
