// Drawings. Change x (left %), y (top %) and w (width px) to move or resize any of them.
export const Engravings = ({ items, tone = 'blue', fade = 0.55 }) => (
  <div className="art" aria-hidden="true">{items.map(([n, x, y, w], i) => <img key={i} src={`/art/${n}-${tone}.png`} alt="" style={{ left: x + '%', top: y + '%', width: w, opacity: fade, animationDelay: `-${i * 1.3}s` }} />)}</div>
)
const icons = {
  people: 'M20 22a8 8 0 1 0 .1 0M44 22a8 8 0 1 0 .1 0M6 52c2-18 26-18 28 0M30 52c2-18 26-18 28 0',
  flag: 'M14 60V6M14 10c14-8 24 8 38 0v26c-14 8-24-8-38 0',
  megaphone: 'M8 26v12h10l28 14V12L18 26zM18 38l4 18h8l-4-16M52 22l8-6M52 32h10',
  puzzle: 'M10 18h14c-4-14 16-14 12 0h16v14c14-4 14 16 0 12v12H10z',
  bulb: 'M32 6c-22 0-22 26-8 34v8h16v-8c14-8 14-34-8-34M26 54h12M28 60h8',
  palette: 'M32 8C-2 8 0 58 32 56c10 0 0-12 10-14s18 0 18-10C60 18 48 8 32 8M18 24h.5M32 18h.5M45 24h.5M16 40h.5',
  brush: 'M56 6L28 34l6 6L62 12zM28 34c-14 0-8 18-22 22 16 8 32-2 28-16',
  camera: 'M6 20h14l5-8h14l5 8h14v34H6zM32 26a11 11 0 1 0 .1 0',
  robot: 'M14 22h36v30H14zM32 22V10M28 8h8M24 34h.5M40 34h.5M24 44h16M6 32v12M58 32v12',
  code: 'M6 10h52v44H6zM6 20h52M24 30l-9 8 9 8M40 30l9 8-9 8',
  music: 'M24 48V12l30-6v36M24 48a8 6 0 1 1-.1 0M54 42a8 6 0 1 1-.1 0',
}
const spots = [[4, 8], [86, 6], [12, 40], [90, 34], [3, 74], [84, 70], [26, 4], [70, 88], [44, 92], [66, 3]]
export const Sketches = ({ names }) => (
  <div className="art" aria-hidden="true">{spots.map(([x, y], i) => <svg key={i} viewBox="0 0 64 64" style={{ left: x + '%', top: y + '%', width: 70 + (i % 3) * 25, animationDelay: `-${i}s` }}><path d={icons[names[i % names.length]]} /><path d={icons[names[i % names.length]]} transform="translate(1.2 .8)" opacity=".4" /></svg>)}</div>
)
export const Logo = () => <svg width="40" height="40" viewBox="0 0 48 48" fill="#dbe8ff" stroke="#2457c5" strokeWidth="3" strokeLinejoin="round" aria-hidden="true"><path d="M8 22h32v20H8zM5 15h38v8H5z" /><path fill="none" d="M24 15v27M24 15C12 15 12 3 20 6c4 2 4 9 4 9s0-7 4-9c8-3 8 9-4 9" /></svg>
