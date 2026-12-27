import { useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import { Engravings } from './art.jsx'
const paths = [['research', 'Research', 'Explore a real question with a mentor.', ['Biology', 'Physics', 'Chemistry']], ['competition', 'Competition', 'Olympiads and contests where you test yourself.', ['Math', 'Coding', 'Robotics']], ['programs', 'Programs', 'Camps, courses and scholarships that help you grow.', ['Camps', 'Courses', 'Scholarships']], ['internship', 'Internship', 'Learn how a real job feels.', ['Design', 'Technology', 'Health']]]
const Photo = ({ src, className = '' }) => <div className={'photo ' + className}><img src={`/pics/${src}.jpg`} alt="" /></div>
function Dial() {
  const [i, setI] = useState(0)
  const [play, setPlay] = useState(() => !matchMedia('(prefers-reduced-motion: reduce)').matches)
  useEffect(() => { if (!play) return; const t = setInterval(() => setI((v) => (v + 1) % 4), 3000); return () => clearInterval(t) }, [play])
  const [key, name, text, tags] = paths[i]
  return (
    <section id="explore" className="explore">
      <Engravings tone="gold" fade={0.8} items={[['phases', 36, 3, 320], ['football', 2, 8, 90], ['racket', 90, 60, 120], ['telescope', 1, 66, 190], ['saturn', 86, 7, 150], ['basketball', 44, 86, 80]]} />
      <div className="dialside">
        <div className="dial">
          <div className="pointer" style={{ rotate: i * 90 + 'deg' }} />
          {paths.map((p, n) => <button key={p[0]} className={`node n${n}` + (n === i ? ' on' : '')} onClick={() => { setI(n); setPlay(false) }}>{p[1]}</button>)}
          <div className="hub">Choose your<br />interest</div>
        </div>
        <button className="btn line" onClick={() => setPlay(!play)}>{play ? 'Pause' : 'Play'}</button>
      </div>
      <div className="info" key={key}>
        <small>SELECTED</small><h2>{name}</h2><p>{text}</p>
        <div className="tags">{tags.map((t) => <span key={t}>{t}</span>)}</div>
        <Link className="btn gold" to={'/explore/' + key}>Explore</Link>
      </div>
    </section>
  )
}
export default function Home({ data }) {
  const [open, setOpen] = useState(null)
  const nums = [
    [data.opps.length, 'opportunities', 'Every opportunity has its deadline, requirements and cost, so you know where to start.'],
    [4, 'branches', 'OppHub has four branches to explore: research, internships, competitions and programs. Find chemistry, maths and more, from Ethiopia and around the world.'],
    [data.clubs.length, 'club with us', 'Meet student clubs and initiatives, learn how to join, and grow together.'],
  ]
  return (
    <main>
      <section className="hero">
        <Engravings items={[['moon', 22, 4, 110], ['saturn', 67, 5, 150], ['globe', 21, 50, 210], ['telescope', 65, 51, 230], ['book', 39, 68, 270], ['football', 58, 59, 75], ['basketball', 33, 63, 70], ['racket', 72, 30, 90], ['phases', 39, 1, 290]]} />
        {[0, 1, 2, 3, 4, 5].map((n) => <Photo key={'l' + n} src={['s0', 's1', 's2', 's3', 's4', 's5', 'science', 'chemistry'][n]} className={'side l s' + n} />)}
        {[0, 1, 2, 3, 4, 5].map((n) => <Photo key={'r' + n} src={['s6', 's7', 'crowd', 's8', 's9', 'biology', 'maths', 's0'][n]} className={'side r s' + n} />)}
        <div className="headline">
          <h1>One opportunity can change your <em>whole story</em></h1>
          <div className="mission"><span>Our Mission</span><p>that every Ethiopian high school student can discover, try and grow.</p></div>
          <a className="btn story" href="#explore">Begin your story</a>
        </div>
        <svg className="wave" viewBox="0 0 1280 80" preserveAspectRatio="none" aria-hidden="true">
          <path d="M0 45q40-30 80 0t80 0 80 0 80 0 80 0 80 0 80 0 80 0 80 0 80 0 80 0 80 0 80 0 80 0 80 0 80 0V80H0z" fill="#fffaf0" />
          <path d="M0 25q40-30 80 0t80 0 80 0 80 0 80 0 80 0 80 0 80 0 80 0 80 0 80 0 80 0 80 0 80 0 80 0 80 0" fill="none" stroke="#fff" strokeWidth="3" />
        </svg>
      </section>
      <section className="wall">
        <img className="crowd" src="/pics/crowd.jpg" alt="Students from many countries holding their flags" />
        <div className="card">
          <h2>Imagine a world where <em>you were here</em></h2>
          <div className="nums">{nums.map(([n, label], k) => <button key={label} onClick={() => setOpen(open === k ? null : k)}><b>{n}</b>{label}</button>)}</div>
          {open !== null && <p className="about" key={open}>{nums[open][2]}</p>}
        </div>
      </section>
      <Dial />
      <section className="showart">
        <h2>Take your time and show your work to the world</h2>
        <div className="artrow">
          <figure><img src="https://commons.wikimedia.org/wiki/Special:FilePath/Van_Gogh_-_Starry_Night_-_Google_Art_Project.jpg?width=960" alt="The Starry Night by Vincent van Gogh" /><figcaption>Sample: The Starry Night, Vincent van Gogh</figcaption></figure>
          <div><p className="about">A picture, a link, a story or a lecture. Yours belongs here.</p><Link className="btn gold big" to="/showcase?add=1">Add your artwork</Link></div>
        </div>
      </section>
      <footer>
        <em>Your story starts here.</em>
      </footer>
    </main>
  )
}
