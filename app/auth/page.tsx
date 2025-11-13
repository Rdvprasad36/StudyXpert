'use client'

import { useEffect } from 'react'

export default function AuthPage() {
  useEffect(() => {
    // Redirect to static login page
    window.location.href = '/static-pages/login.html'
  }, [])

  return (
    <div className="min-h-screen flex items-center justify-center">
      <div className="text-center">
        <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600 mx-auto"></div>
        <p className="mt-4 text-gray-600">Redirecting to login...</p>
      </div>
    </div>
  )
}
