import React, { useEffect, useState } from 'react';
import Sidebar from '../components/Sidebar';

interface Player {
  id: string;
  nome: string;
  // Adicione outros campos relevantes conforme o banco
  [key: string]: any;
}

export default function Players() {
  const [players, setPlayers] = useState<Player[]>([]);
  const [search, setSearch] = useState('');
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');

  useEffect(() => {
    async function fetchPlayers() {
      setLoading(true);
      setError('');
      try {
        const res = await fetch('http://localhost/phoenixomp/api/players.php');
        const data = await res.json();
        if (data.success) {
          setPlayers(data.players);
        } else {
          setError('Erro ao buscar jogadores');
        }
      } catch (err) {
        setError('Erro de conexão com o servidor');
      }
      setLoading(false);
    }
    fetchPlayers();
  }, []);

  const filteredPlayers = players.filter(
    (p) =>
      p.nome?.toLowerCase().includes(search.toLowerCase()) ||
      p.id?.toString().includes(search)
  );

  return (
    <div className="min-h-screen bg-black flex">
      <Sidebar />
      <main className="flex-1 p-6 ml-56">
        <h1 className="text-3xl font-bold mb-6 text-[#DF5454] drop-shadow">Jogadores</h1>
        <input
          type="text"
          placeholder="Buscar por nome ou ID..."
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
            <table className="min-w-full bg-gray-900 rounded-lg shadow-lg border-2 border-[#DF5454]">
              <thead>
                <tr>
                  <th className="px-4 py-2 text-[#DF5454]">ID</th>
                  <th className="px-4 py-2 text-[#DF5454]">Nome</th>
                  {/* Adicione mais colunas conforme necessário */}
                </tr>
              </thead>
              <tbody>
                {filteredPlayers.map((player) => (
                  <tr key={player.id} className="hover:bg-[#2a0a0a] transition">
                    <td className="px-4 py-2 text-white font-mono">{player.id}</td>
                    <td className="px-4 py-2 text-white">{player.nome}</td>
                    {/* Adicione mais células conforme necessário */}
                  </tr>
                ))}
              </tbody>
            </table>
            {filteredPlayers.length === 0 && (
              <div className="text-gray-400 mt-4">Nenhum jogador encontrado.</div>
            )}
          </div>
        )}
      </main>
    </div>
  );
} 