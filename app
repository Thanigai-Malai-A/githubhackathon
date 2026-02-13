"use client";
import { useState } from 'react';

export default function Home() {
  const [username, setUsername] = useState("");
  const [result, setResult] = useState<any>(null);

  const analyze = async () => {
    const res = await fetch('/api/analyze', {
      method: 'POST',
      body: JSON.stringify({ username }),
    });
    setResult(await res.json());
  };

  return (
    <main className="p-10 max-w-2xl mx-auto font-sans">
      <h1 className="text-3xl font-bold mb-6">GitHub Portfolio Analyzer</h1>
      <div className="flex gap-2 mb-8">
        <input 
          className="border p-2 flex-1 rounded text-black" 
          placeholder="Enter GitHub Username"
          onChange={(e) => setUsername(e.target.value)}
        />
        <button onClick={analyze} className="bg-blue-600 text-white px-4 py-2 rounded">Analyze</button>
      </div>

      {result && (
        <div className="border p-6 rounded-lg shadow-lg bg-white text-black">
          <h2 className="text-xl font-semibold">Recruiter Score: {result.score}/100</h2>
          <div className="my-4">
            <h3 className="font-bold">Actionable Tips:</h3>
            <ul className="list-disc ml-5">
              {result.suggestions.map((s: string, i: number) => <li key={i}>{s}</li>)}
            </ul>
          </div>
        </div>
      )}
    </main>
  );
}
