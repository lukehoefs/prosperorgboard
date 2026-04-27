'use client'

import { cn } from '@/lib/utils'

interface ProsperLogoProps {
  className?: string
  size?: 'sm' | 'md' | 'lg' | 'xl'
  showText?: boolean
  variant?: 'full' | 'icon'
}

export function ProsperLogo({ 
  className, 
  size = 'md', 
  showText = true,
  variant = 'full' 
}: ProsperLogoProps) {
  const sizes = {
    sm: { icon: 32, text: 'text-sm', spacing: 'gap-2' },
    md: { icon: 48, text: 'text-lg', spacing: 'gap-3' },
    lg: { icon: 80, text: 'text-2xl', spacing: 'gap-4' },
    xl: { icon: 120, text: 'text-4xl', spacing: 'gap-5' },
  }

  const config = sizes[size]

  return (
    <div className={cn('flex items-center', config.spacing, className)}>
      {/* Atomic/Orbital Logo Icon */}
      <svg 
        viewBox="0 0 100 100" 
        width={config.icon} 
        height={config.icon}
        className="flex-shrink-0"
      >
        {/* Outer circle */}
        <circle 
          cx="50" 
          cy="50" 
          r="45" 
          fill="none" 
          stroke="#1E5BFF" 
          strokeWidth="3"
        />
        {/* Horizontal ellipse */}
        <ellipse 
          cx="50" 
          cy="50" 
          rx="45" 
          ry="18" 
          fill="none" 
          stroke="#1E5BFF" 
          strokeWidth="2"
        />
        {/* Vertical ellipse */}
        <ellipse 
          cx="50" 
          cy="50" 
          rx="18" 
          ry="45" 
          fill="none" 
          stroke="#1E5BFF" 
          strokeWidth="2"
        />
        {/* Horizontal line */}
        <line 
          x1="5" 
          y1="50" 
          x2="95" 
          y2="50" 
          stroke="#1E5BFF" 
          strokeWidth="2"
        />
        {/* Vertical line */}
        <line 
          x1="50" 
          y1="5" 
          x2="50" 
          y2="95" 
          stroke="#1E5BFF" 
          strokeWidth="2"
        />
        {/* Center dot */}
        <circle 
          cx="50" 
          cy="50" 
          r="4" 
          fill="#1E5BFF"
        />
      </svg>

      {/* Text */}
      {showText && variant === 'full' && (
        <div className="flex flex-col">
          <span className={cn(
            'font-bold tracking-tight text-foreground leading-none',
            config.text
          )}>
            PROSPER
          </span>
          <span className={cn(
            'font-mono text-muted-foreground tracking-[0.25em] uppercase',
            size === 'sm' ? 'text-[8px]' : 
            size === 'md' ? 'text-[10px]' : 
            size === 'lg' ? 'text-xs' : 'text-sm'
          )}>
            Manufacturing
          </span>
        </div>
      )}
    </div>
  )
}
