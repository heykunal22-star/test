
### package.json
```json
{
  "name": "monkey-studio",
  "version": "1.0.0",
  "private": true,
  "dependencies": {
    "react": "^18.3.1",
    "react-dom": "^18.3.1",
    "react-router-dom": "^6.22.3",
    "framer-motion": "^11.0.0"
  },
  "devDependencies": {
    "tailwindcss": "^3.4.1",
    "postcss": "^8.4.32",
    "autoprefixer": "^10.4.20",
    "vite": "^5.1.0"
  },
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "preview": "vite preview"
  }
}
```

---

### tailwind.config.js
```js
/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        brand: "#ff6f00", // adjust for your theme
      },
    },
  },
  plugins: [],
}
```

---

### postcss.config.js
```js
export default {
  plugins: {
    tailwindcss: {},
    autoprefixer: {},
  },
}
```

---

### index.css
```css
@tailwind base;
@tailwind components;
@tailwind utilities;

body {
  font-family: 'Inter', sans-serif;
}
```

---

### src/main.jsx
```jsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { BrowserRouter } from 'react-router-dom'
import App from './App'
import './index.css'

ReactDOM.createRoot(document.getElementById('root')).render(
  <BrowserRouter>
    <App />
  </BrowserRouter>
)
```

---

### src/App.jsx
```jsx
import { Routes, Route } from "react-router-dom";
import HomePage from "./pages/HomePage";

export default function App() {
  return (
    <Routes>
      <Route path="/" element={<HomePage />} />
      <Route path="/about" element={<div>About Page</div>} />
      <Route path="/services" element={<div>Services Page</div>} />
      <Route path="/projects" element={<div>Projects Page</div>} />
      <Route path="/contact" element={<div>Contact Page</div>} />
    </Routes>
  );
}
```

---

### src/pages/HomePage.jsx
```jsx
import Hero from "../components/Hero";
import Clients from "../components/Clients";
import Approach from "../components/Approach";
import Team from "../components/Team";
import Services from "../components/Services";
import Stats from "../components/Stats";
import Work from "../components/Work";
import Footer from "../components/Footer";

export default function HomePage() {
  return (
    <div className="w-full min-h-screen">
      <Hero />
      <Clients />
      <Approach />
      <Team />
      <Services />
      <Stats />
      <Work />
      <Footer />
    </div>
  );
}
```

---

### src/components/Hero.jsx
```jsx
export default function Hero() {
  return (
    <section className="flex flex-col md:flex-row items-center justify-between px-8 pt-32 pb-20 bg-gradient-to-b from-white to-gray-100">
      <div className="max-w-xl">
        <h1 className="text-5xl font-extrabold mb-6">We Create Viral Moments 🚀</h1>
        <p className="text-lg text-gray-600 mb-8">
          Monkey Studio is your creative partner for influencer marketing, AI-powered campaigns, and social media growth.
        </p>
        <div className="space-x-4">
          <button className="bg-black text-white px-6 py-3 rounded-full">Get Started</button>
          <button className="border border-black px-6 py-3 rounded-full">Let’s Talk</button>
        </div>
      </div>
      <div className="mt-10 md:mt-0">
        <img src="/assets/hero-image.png" alt="Hero" className="w-[300px] md:w-[400px]" />
      </div>
    </section>
  );
}
```

---

### src/components/Clients.jsx
```jsx
export default function Clients() {
  return (
    <section className="py-12 px-8 flex justify-center gap-8 bg-white">
      <img src="/assets/client1.png" alt="Client 1" className="h-12" />
      <img src="/assets/client2.png" alt="Client 2" className="h-12" />
      <img src="/assets/client3.png" alt="Client 3" className="h-12" />
    </section>
  );
}
```

---

### src/components/Approach.jsx
```jsx
export default function Approach() {
  return (
    <section className="py-20 px-8 bg-gray-100 text-center">
      <h2 className="text-4xl font-bold mb-12">Our Approach</h2>
      <div className="grid md:grid-cols-3 gap-8 max-w-6xl mx-auto">
        <div className="p-6 bg-white shadow rounded-2xl">
          <h3 className="text-xl font-semibold mb-4">Culture</h3>
          <p className="text-gray-600">We craft campaigns rooted in culture to go viral.</p>
        </div>
        <div className="p-6 bg-white shadow rounded-2xl">
          <h3 className="text-xl font-semibold mb-4">Campaign Execution</h3>
          <p className="text-gray-600">Seamless delivery from idea to viral success.</p>
        </div>
        <div className="p-6 bg-white shadow rounded-2xl">
          <h3 className="text-xl font-semibold mb-4">Insights & Performance</h3>
          <p className="text-gray-600">We track and optimize for maximum results.</p>
        </div>
      </div>
    </section>
  );
}
```

---

### src/components/Team.jsx
```jsx
export default function Team() {
  return (
    <section className="py-20 px-8 text-center">
      <h2 className="text-4xl font-bold mb-6">Our Team</h2>
      <p className="text-gray-600 max-w-2xl mx-auto mb-12">
        A passionate group of creators, strategists, and innovators driving viral campaigns.
      </p>
      <div className="bg-black text-white py-12 rounded-2xl">
        <h3 className="text-2xl font-bold mb-4">Let’s Build Together</h3>
        <button className="bg-white text-black px-6 py-3 rounded-full">Join Us</button>
      </div>
    </section>
  );
}
```

---

### src/components/Services.jsx
```jsx
export default function Services() {
  return (
    <section className="py-20 px-8 bg-white">
      <h2 className="text-4xl font-bold text-center mb-12">Marketing Services</h2>
      <div className="grid md:grid-cols-2 gap-8 max-w-6xl mx-auto">
        <div className="p-8 bg-gradient-to-r from-red-500 to-orange-400 text-white rounded-2xl shadow">
          <h3 className="text-2xl font-bold mb-4">YouTube Marketing</h3>
          <p>Engaging campaigns on the world’s largest video platform.</p>
        </div>
        <div className="p-8 bg-gradient-to-r from-pink-500 to-purple-500 text-white rounded-2xl shadow">
          <h3 className="text-2xl font-bold mb-4">Instagram Marketing</h3>
          <p>Trendy reels, viral content & community growth.</p>
        </div>
        <div className="p-8 bg-gradient-to-r from-blue-500 to-sky-400 text-white rounded-2xl shadow">
          <h3 className="text-2xl font-bold mb-4">LinkedIn Marketing</h3>
          <p>Professional campaigns to grow brand trust.</p>
        </div>
        <div className="p-8 bg-gradient-to-r from-indigo-500 to-blue-600 text-white rounded-2xl shadow">
          <h3 className="text-2xl font-bold mb-4">Facebook Marketing</h3>
          <p>Community engagement and targeted ad campaigns.</p>
        </div>
      </div>
    </section>
  );
}
```

---

### src/components/Stats.jsx
```jsx
export default function Stats() {
  return (
    <section className="py-20 px-8 bg-gray-100 text-center">
      <div className="grid md:grid-cols-3 gap-8 max-w-4xl mx-auto">
        <div>
          <h3 className="text-4xl font-bold mb-2">200M+</h3>
          <p className="text-gray-600">Views Generated</p>
        </div>
        <div>
          <h3 className="text-4xl font-bold mb-2">1M+</h3>
          <p className="text-gray-600">Engagements</p>
        </div>
        <div>
          <h3 className="text-4xl font-bold mb-2">320%</h3>
          <p className="text-gray-600">Growth in Stats</p>
        </div>
      </div>
    </section>
  );
}
```

---

### src/components/Work.jsx
```jsx
export default function Work() {
  return (
    <section className="py-20 px-8 bg-white">
      <h2 className="text-4xl font-bold text-center mb-12">Our Work</h2>
      <div className="grid md:grid-cols-3 gap-8 max-w-6xl mx-auto">
        <div className="bg-gray-100 p-6 rounded-2xl shadow">Project 1</div>
        <div className="bg-gray-100 p-6 rounded-2xl shadow">Project 2</div>
        <div className="bg-gray-100 p-6 rounded-2xl shadow">Project 3</div>
      </div>
    </section>
  );
}
```

---

### src/components/Footer.jsx
```jsx
export default function Footer() {
  return (
    <footer className="py-6 px-8 bg-black text-white text-center">
      <p>© {new Date().getFullYear()} Monkey Studio. All rights reserved.</p>
    </footer>
  );
}
```