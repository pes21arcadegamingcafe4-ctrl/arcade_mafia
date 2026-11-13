import { useEffect, useState } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { ArrowRight, Eye, EyeOff, KeyRound, Users } from 'lucide-react';
import { fetchGameByCode, fetchRoles } from '@/lib/api';
import { RoleImage } from '@/components/RoleImage';
import { getSideLabel, getSideColor, getSideBorderColor } from '@/lib/sides';
import type { Game, Role } from '@/types';

export function JoinGame() {
  const navigate = useNavigate();
  const [code, setCode] = useState('');
  const [playerName, setPlayerName] = useState('');
  const [game, setGame] = useState<Game | null>(null);
  const [roles, setRoles] = useState<Role[]>([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');
  const [revealed, setRevealed] = useState(false);
  const [searched, setSearched] = useState(false);

  useEffect(() => {
    fetchRoles()
      .then(setRoles)
      .catch(console.error);
  }, []);

  const handleSearch = async () => {
    if (code.trim().length < 3) return;
    setLoading(true);
    setError('');
    setSearched(false);
    try {
      const g = await fetchGameByCode(code.trim());
      if (!g) {
        setError('اتاقی با این کد پیدا نشد');
        setGame(null);
      } else if (g.status === 'finished') {
        setError('این بازی تمام شده');
        setGame(null);
      } else {
        setGame(g);
      }
    } catch (err) {
      console.error(err);
      setError('خطا در جستجو');
    }
    setLoading(false);
    setSearched(true);
  };

  const myAssignment = game?.role_assignments.find((a) => a.player_name === playerName.trim());
  const myRole = myAssignment ? roles.find((r) => r.id === myAssignment.role_id) : null;
  const playerExists = game?.player_names.includes(playerName.trim());

  const handleReveal = () => {
    if (!playerExists) {
      setError('این نام در لیست بازیکنان نیست');
      return;
    }
    setError('');
    setRevealed(true);
  };

  if (revealed && myRole) {
    return (
      <div className="flex flex-col items-center justify-center min-h-[70vh] gap-6 animate-scale-in px-4">
        <div className="text-center">
          <p className="text-gray-500 text-sm mb-1">{playerName}</p>
          <h2 className="text-2xl font-bold text-white">نقش شما</h2>
        </div>

        <div className={`w-full max-w-sm aspect-[3/4] rounded-3xl bg-gradient-to-br from-navy-700 to-navy-900 border-2 ${getSideBorderColor(myRole.side)} flex flex-col items-center justify-center gap-4 p-6`}>
          <RoleImage role={myRole} size="lg" />
          <h3 className="text-2xl font-bold text-white">{myRole.name}</h3>
          <p className={`text-lg font-bold ${getSideColor(myRole.side)}`}>
            {getSideLabel(myRole.side)}
          </p>
          <p className="text-sm text-gray-400 text-center leading-relaxed">{myRole.description}</p>
          <button
            onClick={() => setRevealed(false)}
            className="text-gray-500 text-sm flex items-center gap-1 hover:text-white transition-colors mt-2"
          >
            <EyeOff className="w-4 h-4" />
            پنهان کن
          </button>
        </div>

        <Link to="/" className="btn-ghost flex items-center gap-1 text-sm">
          <ArrowRight className="w-4 h-4" />
          بازگشت به صفحه اصلی
        </Link>
      </div>
    );
  }

  return (
    <div className="space-y-6 animate-fade-in max-w-xl mx-auto">
      <div className="flex items-center gap-3">
        <button onClick={() => navigate('/')} className="btn-ghost p-2">
          <ArrowRight className="w-5 h-5" />
        </button>
        <h1 className="text-2xl font-bold text-white">ورود به اتاق بازی</h1>
      </div>

      <div className="card space-y-4">
        <div>
          <label className="block text-sm text-gray-400 mb-2">کد اتاق</label>
          <div className="flex items-center gap-2">
            <div className="flex items-center gap-2 flex-1 p-3 rounded-xl bg-navy-900 border border-navy-600">
              <KeyRound className="w-5 h-5 text-gold-500" />
              <input
                className="flex-1 bg-transparent text-white outline-none text-center text-lg font-bold tracking-widest uppercase"
                placeholder="ABCDE"
                value={code}
                maxLength={5}
                onChange={(e) => setCode(e.target.value.toUpperCase())}
                dir="ltr"
              />
            </div>
            <button
              onClick={handleSearch}
              disabled={code.trim().length < 3 || loading}
              className="btn-primary"
            >
              {loading ? '...' : 'جستجو'}
            </button>
          </div>
        </div>

        {error && (
          <p className="text-sm text-red-400">{error}</p>
        )}

        {game && (
          <div className="space-y-4 pt-2 border-t border-navy-600">
            <div className="flex items-center gap-2 text-sm text-gray-400">
              <Users className="w-4 h-4 text-ice-400" />
              بازی: <span className="text-white font-bold">{game.name}</span>
            </div>

            <div>
              <label className="block text-sm text-gray-400 mb-2">نام شما</label>
              <input
                className="input-field"
                placeholder="همون اسمی که گرداننده ثبت کرده"
                value={playerName}
                onChange={(e) => setPlayerName(e.target.value)}
              />
            </div>

            {searched && playerName.trim() && !playerExists && (
              <p className="text-sm text-red-400">این نام در لیست بازیکنان این اتاق نیست</p>
            )}

            <button
              onClick={handleReveal}
              disabled={!playerName.trim() || !playerExists}
              className="btn-primary w-full flex items-center justify-center gap-2"
            >
              <Eye className="w-5 h-5" />
              دیدن نقش من
            </button>
          </div>
        )}
      </div>

      <div className="card text-center">
        <p className="text-sm text-gray-500">
          کد اتاق رو از گرداننده بازی بگیرید. بعد از وارد کردن کد و نامتون، نقشتون فقط روی گوشی خودتون نمایش داده میشه.
        </p>
      </div>
    </div>
  );
}
