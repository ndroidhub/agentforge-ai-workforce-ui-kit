/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{js,ts,jsx,tsx}'],
  darkMode: 'class',
  theme: {
    extend: {
      colors: {
        af: {
          dark: {
            canvas: '#05050A',
            surface: '#0E101D',
            elevated: '#16192E',
            primary: '#4F7DF3',
            accent: '#E13B5A',
            success: '#10B981',
            warning: '#F59E0B',
            ink: '#F4F5F8',
            muted: '#9CA3AF',
            border: '#232742',
          },
          light: {
            canvas: '#F7F8FC',
            surface: '#FFFFFF',
            elevated: '#EEF1F8',
            primary: '#255FBA',
            accent: '#C1311D',
            success: '#059669',
            warning: '#D97706',
            ink: '#0B0D17',
            muted: '#52586B',
            border: '#DCE1EE',
          },
        },
      },
      fontFamily: {
        display: ['"Plus Jakarta Sans"', 'system-ui', 'sans-serif'],
        sans: ['Inter', 'system-ui', 'sans-serif'],
        mono: ['"JetBrains Mono"', 'monospace'],
      },
      borderRadius: {
        bento: '20px',
        pill: '9999px',
      },
    },
  },
  plugins: [],
};
