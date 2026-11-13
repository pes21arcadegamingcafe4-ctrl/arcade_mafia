import type { Side } from '@/types';

export const SIDES: { value: Side; label: string; color: string; bgColor: string; borderColor: string }[] = [
  { value: 'mafia', label: 'مافیا', color: 'text-gold-500', bgColor: 'bg-gold-500/20', borderColor: 'border-gold-700' },
  { value: 'citizen', label: 'شهروند', color: 'text-ice-400', bgColor: 'bg-ice-500/20', borderColor: 'border-ice-500/50' },
  { value: 'independent', label: 'مستقل', color: 'text-emerald-400', bgColor: 'bg-emerald-500/20', borderColor: 'border-emerald-600/50' },
  { value: 'faceless', label: 'بی‌چهره', color: 'text-fuchsia-400', bgColor: 'bg-fuchsia-500/20', borderColor: 'border-fuchsia-600/50' },
];

export function getSideLabel(side: Side): string {
  return SIDES.find((s) => s.value === side)?.label ?? side;
}

export function getSideColor(side: Side): string {
  return SIDES.find((s) => s.value === side)?.color ?? '';
}

export function getSideBgColor(side: Side): string {
  return SIDES.find((s) => s.value === side)?.bgColor ?? '';
}

export function getSideBorderColor(side: Side): string {
  return SIDES.find((s) => s.value === side)?.borderColor ?? '';
}
