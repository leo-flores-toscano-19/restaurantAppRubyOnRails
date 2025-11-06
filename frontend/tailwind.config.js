/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    "./src/**/*.{html,ts}",
  ],
  theme: {
    extend: {
      colors: {
        // Custom colors matching original app
        'sky-blue': {
          50: '#f0f9ff',
          100: '#e0f2fe',
          200: '#bae6fd',
          300: '#7dd3fc',
          400: '#38bdf8',
          500: '#0ea5e9',
          600: '#0284c7',
          700: '#0369a1',
          800: '#075985',
          900: '#0c4a6e',
        },
      },
      backgroundImage: {
        'gradient-sky-blue': 'linear-gradient(to right, #0ea5e9, #0284c7)',
        'gradient-red-green': 'linear-gradient(to right, #ef4444, #22c55e)',
        'gradient-purple-pink': 'linear-gradient(to right, #a855f7, #ec4899)',
      },
    },
  },
  plugins: [],
}

