'use client'

export default function HomeContent() {
  return (
    <div className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-100">
      <div className="container mx-auto px-4 py-16">
        <div className="text-center">
          <h1 className="text-4xl font-bold text-gray-900 mb-4">
            Open Deep Research
          </h1>
          <p className="text-xl text-gray-600 mb-8">
            AI-powered research assistant for comprehensive analysis and reporting
          </p>
          <div className="bg-white rounded-lg shadow-lg p-8 max-w-2xl mx-auto">
            <p className="text-gray-700">
              Welcome to Open Deep Research. This platform helps you conduct thorough research
              using advanced AI models to analyze multiple sources and generate comprehensive reports.
            </p>
          </div>
        </div>
      </div>
    </div>
  )
}
