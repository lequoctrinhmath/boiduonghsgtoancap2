import { useMemo } from 'react'
import katex from 'katex'

/**
 * Component hiển thị văn bản có nhúng công thức Toán học LaTeX.
 * Hỗ trợ cả công thức nội dòng ($...$) và công thức khối ($$...$$).
 */
export default function MathRenderer({ content = '', className = '' }) {
  const segments = useMemo(() => {
    if (!content) return []

    // Tách chuỗi theo $$...$$ trước, sau đó tách theo $...$
    const pattern = /(\$\$[\s\S]+?\$\$|\$[^$\n]+?\$)/g
    return content.split(pattern).filter(Boolean)
  }, [content])

  return (
    <span className={className}>
      {segments.map((segment, index) => {
        if (segment.startsWith('$$') && segment.endsWith('$$')) {
          const tex = segment.slice(2, -2).trim()
          try {
            const html = katex.renderToString(tex, {
              displayMode: true,
              throwOnError: false,
            })
            return (
              <span
                key={index}
                className="block my-2"
                dangerouslySetInnerHTML={{ __html: html }}
              />
            )
          } catch {
            return <code key={index}>{segment}</code>
          }
        }

        if (segment.startsWith('$') && segment.endsWith('$')) {
          const tex = segment.slice(1, -1).trim()
          try {
            const html = katex.renderToString(tex, {
              displayMode: false,
              throwOnError: false,
            })
            return (
              <span
                key={index}
                dangerouslySetInnerHTML={{ __html: html }}
              />
            )
          } catch {
            return <code key={index}>{segment}</code>
          }
        }

        return <span key={index}>{segment}</span>
      })}
    </span>
  )
}
