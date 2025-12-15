import { useEffect, useState } from "react";
import { TrendingUp, TrendingDown, Leaf, Recycle, Factory } from "lucide-react";
import type { DashboardStats } from "@/shared/types";
import { BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer, Legend } from "recharts";

export default function Dashboard() {
  // Updated: 2025-12-09 12:00 - Data refresh
  const [stats, setStats] = useState<DashboardStats | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    fetch("/api/dashboard", {
      credentials: "include",
    })
      .then((res) => {
        if (!res.ok) {
          throw new Error(`HTTP error! status: ${res.status}`);
        }
        return res.json();
      })
      .then((data) => {
        setStats(data);
        setLoading(false);
      })
      .catch((error) => {
        console.error("Failed to fetch dashboard data:", error);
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

  const monthChange = stats
    ? ((stats.monthlyCollected - stats.previousMonthCollected) / (stats.previousMonthCollected || 1)) * 100
    : 0;

  const chartData = [
    {
      name: "Mês Anterior",
      kg: stats?.previousMonthCollected || 0,
    },
    {
      name: "Mês Atual",
      kg: stats?.monthlyCollected || 0,
    },
  ];

  return (
    <div>
      <div className="mb-8">
        <h1 className="text-3xl font-bold text-gray-900">Dashboard Ambiental</h1>
        <p className="text-gray-500 mt-1">Visão geral do seu impacto ambiental</p>
      </div>

      {/* Stats Grid */}
      <div className="grid grid-cols-1 md:grid-cols-2 gap-6 mb-8">
        {/* Monthly Collected */}
        <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
          <div className="flex items-center justify-between mb-4">
            <div className="p-3 bg-emerald-100 rounded-lg">
              <Leaf className="w-6 h-6 text-emerald-600" />
            </div>
            {monthChange >= 0 ? (
              <div className="flex items-center text-green-600 text-sm font-medium">
                <TrendingUp className="w-4 h-4 mr-1" />
                {monthChange.toFixed(1)}%
              </div>
            ) : (
              <div className="flex items-center text-red-600 text-sm font-medium">
                <TrendingDown className="w-4 h-4 mr-1" />
                {Math.abs(monthChange).toFixed(1)}%
              </div>
            )}
          </div>
          <h3 className="text-2xl font-bold text-gray-900">
            {(stats?.monthlyCollected || 0).toFixed(0)} kg
          </h3>
          <p className="text-sm text-gray-500 mt-1">Coletado este mês</p>
        </div>

        {/* Yearly Collected */}
        <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
          <div className="flex items-center justify-between mb-4">
            <div className="p-3 bg-blue-100 rounded-lg">
              <Factory className="w-6 h-6 text-blue-600" />
            </div>
          </div>
          <h3 className="text-2xl font-bold text-gray-900">
            {(stats?.yearlyCollected || 0).toFixed(0)} kg
          </h3>
          <p className="text-sm text-gray-500 mt-1">Total anual</p>
        </div>
      </div>

      {/* Chart */}
      <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
        <h2 className="text-lg font-semibold text-gray-900 mb-6">
          Comparativo Mensal (kg)
        </h2>
        <ResponsiveContainer width="100%" height={300}>
          <BarChart data={chartData}>
            <CartesianGrid strokeDasharray="3 3" stroke="#e5e7eb" />
            <XAxis dataKey="name" stroke="#6b7280" />
            <YAxis stroke="#6b7280" />
            <Tooltip
              contentStyle={{
                backgroundColor: "#fff",
                border: "1px solid #e5e7eb",
                borderRadius: "8px",
              }}
            />
            <Legend />
            <Bar dataKey="kg" fill="#10b981" name="Resíduos Coletados (kg)" radius={[8, 8, 0, 0]} />
          </BarChart>
        </ResponsiveContainer>
      </div>

      {/* Environmental Impact */}
      <div className="mt-8 bg-gradient-to-br from-emerald-50 to-teal-50 rounded-xl p-6 border border-emerald-200">
        <h2 className="text-xl font-semibold text-gray-900 mb-4">
          Impacto Ambiental Estimado
        </h2>
        <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
          <div>
            <p className="text-sm text-gray-600 mb-1">Árvores Preservadas</p>
            <p className="text-2xl font-bold text-emerald-700">
              {Math.floor((stats?.yearlyCollected || 0) / 100)}
            </p>
          </div>
          <div>
            <p className="text-sm text-gray-600 mb-1">Água Economizada (L)</p>
            <p className="text-2xl font-bold text-blue-700">
              {Math.floor((stats?.yearlyCollected || 0) * 50)}
            </p>
          </div>
          <div>
            <p className="text-sm text-gray-600 mb-1">Energia Economizada (kWh)</p>
            <p className="text-2xl font-bold text-purple-700">
              {Math.floor((stats?.yearlyCollected || 0) * 1.5)}
            </p>
          </div>
        </div>
      </div>
    </div>
  );
}
