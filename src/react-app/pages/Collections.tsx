import { useEffect, useState } from "react";
import { Link } from "react-router";
import { format } from "date-fns";
import { ptBR } from "date-fns/locale";
import { Truck, Calendar, Weight, Clock, Eye } from "lucide-react";
import type { Collection } from "@/shared/types";

export default function Collections() {
  // Updated: 2025-12-09 12:00 - Data refresh
  const [collections, setCollections] = useState<Collection[]>([]);
  const [loading, setLoading] = useState(true);
  const [filter, setFilter] = useState<string>("all");

  useEffect(() => {
    fetch("/api/collections", {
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
          setCollections(data);
        } else {
          console.error("Invalid data format received:", data);
          setCollections([]);
        }
        setLoading(false);
      })
      .catch((error) => {
        console.error("Failed to fetch collections:", error);
        setCollections([]);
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

  const getStatusColor = (status: string) => {
    switch (status) {
      case "completed":
        return "bg-green-100 text-green-800";
      case "scheduled":
        return "bg-blue-100 text-blue-800";
      case "in_progress":
        return "bg-yellow-100 text-yellow-800";
      case "cancelled":
        return "bg-red-100 text-red-800";
      default:
        return "bg-gray-100 text-gray-800";
    }
  };

  const getStatusLabel = (status: string) => {
    switch (status) {
      case "completed":
        return "Concluída";
      case "scheduled":
        return "Agendada";
      case "in_progress":
        return "Em Andamento";
      case "cancelled":
        return "Cancelada";
      default:
        return status;
    }
  };

  const filteredCollections =
    filter === "all"
      ? collections
      : collections.filter((c) => c.status === filter);

  return (
    <div>
      <div className="mb-8">
        <h1 className="text-3xl font-bold text-gray-900">Coletas</h1>
        <p className="text-gray-500 mt-1">Acompanhe suas coletas programadas e realizadas</p>
      </div>

      {/* Filters */}
      <div className="mb-6 flex flex-wrap gap-2">
        <button
          onClick={() => setFilter("all")}
          className={`px-4 py-2 rounded-lg font-medium transition-colors ${
            filter === "all"
              ? "bg-emerald-600 text-white"
              : "bg-white text-gray-700 border border-gray-300 hover:bg-gray-50"
          }`}
        >
          Todas
        </button>
        <button
          onClick={() => setFilter("scheduled")}
          className={`px-4 py-2 rounded-lg font-medium transition-colors ${
            filter === "scheduled"
              ? "bg-emerald-600 text-white"
              : "bg-white text-gray-700 border border-gray-300 hover:bg-gray-50"
          }`}
        >
          Agendadas
        </button>
        <button
          onClick={() => setFilter("in_progress")}
          className={`px-4 py-2 rounded-lg font-medium transition-colors ${
            filter === "in_progress"
              ? "bg-emerald-600 text-white"
              : "bg-white text-gray-700 border border-gray-300 hover:bg-gray-50"
          }`}
        >
          Em Andamento
        </button>
        <button
          onClick={() => setFilter("completed")}
          className={`px-4 py-2 rounded-lg font-medium transition-colors ${
            filter === "completed"
              ? "bg-emerald-600 text-white"
              : "bg-white text-gray-700 border border-gray-300 hover:bg-gray-50"
          }`}
        >
          Concluídas
        </button>
      </div>

      {/* Collections Grid */}
      <div className="grid grid-cols-1 gap-4">
        {filteredCollections.length === 0 ? (
          <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-12 text-center">
            <Truck className="w-12 h-12 text-gray-400 mx-auto mb-4" />
            <p className="text-gray-500">Nenhuma coleta encontrada</p>
          </div>
        ) : (
          filteredCollections.map((collection) => (
            <div
              key={collection.id}
              className="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover:shadow-md transition-shadow"
            >
              <div className="flex flex-col md:flex-row md:items-center md:justify-between gap-4">
                <div className="flex-1">
                  <div className="flex items-center gap-3 mb-3">
                    <span className="font-mono text-sm font-semibold text-gray-900">
                      #{collection.collection_number}
                    </span>
                    <span
                      className={`px-3 py-1 rounded-full text-xs font-medium ${getStatusColor(
                        collection.status
                      )}`}
                    >
                      {getStatusLabel(collection.status)}
                    </span>
                  </div>

                  <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4 text-sm">
                    <div className="flex items-center gap-2 text-gray-600">
                      <Calendar className="w-4 h-4" />
                      <span>
                        {format(new Date(collection.scheduled_date), "dd/MM/yyyy", {
                          locale: ptBR,
                        })}
                      </span>
                    </div>

                    <div className="flex items-center gap-2 text-gray-600">
                      <Clock className="w-4 h-4" />
                      <span>{collection.waste_type}</span>
                    </div>

                    {collection.actual_weight && (
                      <div className="flex items-center gap-2 text-gray-600">
                        <Weight className="w-4 h-4" />
                        <span>{collection.actual_weight} kg</span>
                      </div>
                    )}

                    {collection.driver_name && (
                      <div className="flex items-center gap-2 text-gray-600">
                        <Truck className="w-4 h-4" />
                        <span>{collection.driver_name}</span>
                      </div>
                    )}
                  </div>

                  {collection.notes && (
                    <p className="mt-3 text-sm text-gray-500">{collection.notes}</p>
                  )}
                </div>

                <div className="flex items-center gap-2">
                  <Link
                    to={`/collections/${collection.id}/timeline`}
                    className="flex items-center gap-2 px-4 py-2 bg-emerald-600 text-white rounded-lg hover:bg-emerald-700 transition-colors"
                  >
                    <Eye className="w-4 h-4" />
                    <span>Ver Timeline</span>
                  </Link>
                </div>
              </div>
            </div>
          ))
        )}
      </div>
    </div>
  );
}
