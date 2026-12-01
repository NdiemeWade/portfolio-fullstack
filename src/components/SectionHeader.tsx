import Link from 'next/link'

interface SectionHeaderProps {
  eyebrow: string
  title: string
  href?: string
  linkLabel?: string
}

export default function SectionHeader({ eyebrow, title, href, linkLabel }: SectionHeaderProps) {
  return (
    <div className="flex flex-col gap-4 border-b border-line pb-6 sm:flex-row sm:items-end sm:justify-between">
      <div className="space-y-1">
        <span className="eyebrow">{eyebrow}</span>
        <h2 className="font-serif text-3xl font-bold sm:text-4xl">
          {title}
          <span className="text-rose-bright">.</span>
        </h2>
      </div>
      {href && linkLabel && (
        <Link href={href} className="btn btn-secondary self-start sm:self-auto">
          {linkLabel} →
        </Link>
      )}
    </div>
  )
}
