'use client'

import { useEffect } from 'react'
import { useAuth } from '@/lib/auth-context'

export default function AuthWrapper({ children }: { children: React.ReactNode }) {
  const { user, loading } = useAuth()

  useEffect(() => {
    if (!loading && !user) {
      // Redirect to login.html instead of /auth
      window.location.href = '/static-pages/login.html'
    }
  }, [user, loading])

  // Show loading state while checking authentication
  if (loading) {
    return (
      <div className="min-h-screen flex items-center justify-center">
        <div className="text-center">
          <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600 mx-auto"></div>
          <p className="mt-4 text-gray-600">Checking authentication...</p>
        </div>
      </div>
    )
  }

  // If not authenticated, don't render children (redirect will happen in useEffect)
  if (!user) {
    return null
  }

  return <>{children}</>
}
