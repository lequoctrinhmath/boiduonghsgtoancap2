import { Link } from 'react-router-dom'

/**
 * Logo thương hiệu chính thức TOÁN THẦY TRỊNH kết hợp phông chữ tiếng Việt chuẩn học thuật.
 */
export default function LogoT3({ to = '/', compact = false }) {
  return (
    <Link to={to} className="inline-flex items-center gap-3 group">
      <div className="relative h-11 w-11 shrink-0 overflow-hidden rounded-full bg-white ring-2 ring-brand-green/25 shadow-sm transition-transform group-hover:scale-105">
        <img
          src="/logo-toan-thay-trinh.png"
          alt="Logo Toán Thầy Trịnh"
          className="h-full w-full object-cover"
        />
      </div>

      {!compact && (
        <div className="flex flex-col">
          <span className="font-display text-sm sm:text-base font-bold tracking-wide text-slate-900 leading-snug">
            TOÁN THẦY TRỊNH
          </span>
          <span className="text-[11px] font-semibold tracking-wider text-brand-green uppercase">
            Bồi dưỡng HSG Toán Cấp 2 • Olympiad Math
          </span>
        </div>
      )}
    </Link>
  )
}
