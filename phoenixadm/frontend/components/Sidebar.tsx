import React from 'react';
import Link from 'next/link';

const menu = [
  { name: 'Dashboard', href: '/dashboard', color: 'text-[#DF5454]' },
  { name: 'Jogadores', href: '/players', color: 'text-[#DF5454]' },
  { name: 'Staff', href: '/staff', color: 'text-blue-400' },
];

export default function Sidebar() {
  return (
    <aside className="fixed top-0 left-0 h-full w-56 bg-black border-r-2 border-[#DF5454] shadow-xl flex flex-col items-center py-8 z-50">
      <div className="mb-10">
        <span className="text-2xl font-extrabold text-[#DF5454] drop-shadow">Phoenix ADM</span>
      </div>
      <nav className="flex flex-col gap-4 w-full">
        {menu.map((item) => (
          <Link key={item.href} href={item.href} className={`w-full px-6 py-3 rounded-lg font-bold text-lg hover:bg-[#1a0a1a] transition ${item.color} hover:scale-105`}>
            {item.name}
          </Link>
        ))}
      </nav>
      <div className="mt-auto mb-4 text-xs text-gray-600">v1.0 • Cyberpunk HUD</div>
    </aside>
  );
} 