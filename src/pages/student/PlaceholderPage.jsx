import { Link } from 'react-router-dom'
import { ArrowLeft, Construction } from 'lucide-react'

/**
 * Trang thông báo lộ trình cho các phân hệ sẽ triển khai ở Giai đoạn 3–4.
 */
export default function PlaceholderPage({ title, description, stageLabel }) {
  return (
    <div className="mx-auto max-w-xl rounded-2xl border border-slate-200 bg-white p-8 text-center shadow-xs">
      <div className="mx-auto mb-4 flex h-12 w-12 items-center justify-center rounded-2xl bg-brand-green-light text-brand-green">
        <Construction className="h-6 w-6" />
      </div>
      <span className="inline-block rounded-full bg-slate-100 px-3 py-1 text-xs font-bold text-slate-600 mb-3">
        {stageLabel}
      </span>
      <h1 className="font-display text-xl font-extrabold text-slate-900">
        {title}
      </h1>
      <p className="mt-2 text-sm text-slate-600">{description}</p>
      <Link
        to="/"
        className="mt-6 inline-flex items-center gap-2 rounded-xl bg-brand-green px-4 py-2.5 text-sm font-bold text-white hover:bg-brand-green-dark transition-colors"
      >
        <ArrowLeft className="h-4 w-4" />
        <span>Quay về Trang chủ</span>
      </Link>
    </div>
  )
}
