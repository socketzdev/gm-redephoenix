import React, { useEffect, useState } from 'react';
import Sidebar from '../components/Sidebar';

interface Staff {
  id: string;
  usuario: string;
  // Adicione outros campos relevantes conforme o banco
  [key: string]: any;
}

export default function Staff() {
  const [staff, setStaff] = useState<Staff[]>([]);
  const [search, setSearch] = useState('');
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');

  useEffect(() => {
    async function fetchStaff() {
      setLoading(true);
      setError('');
      try {
        const res = await fetch('http://localhost/phoenixomp/api/staff.php');
        const data = await res.json();
        if (data.success) {
          setStaff(data.staff);
        } else {
          setError('Erro ao buscar staff');
        }
      } catch (err) {
        setError('Erro de conexão com o servidor');
      }
      setLoading(false);
    }
    fetchStaff();
  }, []);

  const filteredStaff = staff.filter(
    (s) =>
      s.usuario?.toLowerCase().includes(search.toLowerCase()) ||
      s.id?.toString().includes(search)
  );

  return (
    <div className="min-h-screen bg-black flex">
      <Sidebar />
      <main className="flex-1 p-6 ml-56">
        <h1 className="text-3xl font-bold mb-6 text-[#DF5454] drop-shadow">Staff / Admins</h1>
        <input
          type="text"
          placeholder="Buscar por usuário ou ID..."
          value={search}
          onChange={e => setSearch(e.target.value)}
          className="mb-6 px-4 py-2 rounded bg-gray-800 text-white focus:outline-none focus:ring-2 focus:ring-[#DF5454] w-full max-w-md"
        />
        {loading ? (
          <div className="text-white">Carregando...</div>
        ) : error ? (
          <div className="text-red-500">{error}</div>
        ) : (
          <div className="overflow-x-auto">
            <table className="min-w-full bg-gray-900 rounded-lg shadow-lg border-2 border-blue-500">
              <thead>
                <tr>
                  <th className="px-4 py-2 text-blue-400">ID</th>
                  <th className="px-4 py-2 text-blue-400">Usuário</th>
                  {/* Adicione mais colunas conforme necessário */}
                </tr>
              </thead>
              <tbody>
                {filteredStaff.map((s) => (
                  <tr key={s.id} className="hover:bg-[#0a1a2a] transition">
                    <td className="px-4 py-2 text-white font-mono">{s.id}</td>
                    <td className="px-4 py-2 text-white">{s.usuario}</td>
                    {/* Adicione mais células conforme necessário */}
                  </tr>
                ))}
              </tbody>
            </table>
            {filteredStaff.length === 0 && (
              <div className="text-gray-400 mt-4">Nenhum staff/admin encontrado.</div>
            )}
          </div>
        )}
      </main>
    </div>
  );
} 