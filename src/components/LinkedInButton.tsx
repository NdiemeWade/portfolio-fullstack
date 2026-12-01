import { SITE } from '@/lib/site'

export default function LinkedInButton({ className = '' }: { className?: string }) {
  return (
    <a
      href={SITE.linkedin}
      target="_blank"
      rel="noopener noreferrer"
      className={`btn btn-linkedin ${className}`}
    >
      <span
        aria-hidden="true"
        className="grid h-4 w-4 place-items-center rounded-[3px] bg-white text-[11px] font-bold leading-none text-linkedin"
      >
        in
      </span>
      LinkedIn
    </a>
  )
}
