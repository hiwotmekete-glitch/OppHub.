import { useEffect, useState } from 'react'
import { useParams, useSearchParams } from 'react-router-dom'
import { api } from './lib/api.js'
import { Sketches } from './art.jsx'
import pencil from './sketches.js'
const Pencils = () => <div className="art pencil" aria-hidden="true">{[['dome', 2, 6], ['quill', 82, 4], ['candle', 1, 52], ['column', 84, 45], ['openbook', 8, 82], ['dome', 76, 80]].map(([n, x, y], i) => <img key={i} src={pencil[n]} alt="" style={{ left: x + '%', top: y + '%', animationDelay: `-${i * 1.4}s` }} />)}</div>
function Social({ id, data, refresh, needLogin }) {
  const [text, setText] = useState('')
  const [talk, setTalk] = useState(false)
  const list = data.comments[id] || []
  const count = data.counts[id] || 0
  const run = async (job) => {
    if (!data.me) { needLogin(); return false }
    try { await job(); await refresh(); return true } catch (e) { alert(e.message); return false }
  }
  return (
    <div className="social">
      <div className="counts">
        <button aria-label="Like" aria-pressed={!!data.likes[id]} onClick={() => run(() => api.like(id, data.likes[id]))}>{data.likes[id] ? '\u2665' : '\u2661'} <b>{count}</b></button>
        <button aria-expanded={talk} onClick={() => setTalk(!talk)}>Comments <b>{list.length}</b></button>
      </div>
      {talk && <>{list.map((c, i) => <p key={i}>{c}</p>)}
        <form onSubmit={async (e) => { e.preventDefault(); if (text.trim() && await run(() => api.comment(id, text.trim()))) setText('') }}><input aria-label="Comment" placeholder="Say something kind" value={text} onChange={(e) => setText(e.target.value)} /></form></>}
    </div>
  )
}
const topics = [['bio', 'biology', 'Biology'], ['chem', 'chemistry', 'Chemistry'], ['math', 'maths', 'Maths'], ['scien', 'science', 'Science']]
const filler = ['i', 'want', 'find', 'me', 'show', 'a', 'an', 'the', 'for', 'in', 'of', 'to', 'some', 'please', 'opportunity', 'opportunities', 'competition', 'competitions', 'program', 'programs', 'research', 'internship', 'internships']
export function Explore({ data, refresh, needLogin }) {
  const { kind } = useParams()
  const [q, setQ] = useState('')
  const words = q.toLowerCase().split(/[^a-z]+/).filter((w) => w && !filler.includes(w)).map((w) => (w === 'maths' ? 'math' : w))
  const found = data.opps.filter((o) => o.kind === kind && (!words.length || words.some((w) => (o.title + ' ' + o.area + ' ' + o.scope).toLowerCase().includes(w))))
  const topic = topics.find(([key]) => words.some((w) => w.startsWith(key)))
  return (
    <main className="page explorepage">
      <Sketches names={['bulb', 'code', 'robot', 'puzzle']} />
      <h1><em>{kind}</em></h1>
      <div className="ai">
        <label htmlFor="ai">Ask the AI browser</label>
        <input id="ai" placeholder="I want chemistry olympiads" value={q} onChange={(e) => setQ(e.target.value)} />
        <small>It matches the words you type.</small>
      </div>
      {topic ? <div className="feature" key={topic[1]}><img src={`/pics/${topic[1]}.jpg`} alt="" /><h2>Explore {topic[2]}</h2></div>
        : kind === 'competition' && <div className="feature gold-aim"><img src="/pics/medal.png" alt="" /><h2>Aim for the gold</h2><img src="/pics/olympiad.jpg" alt="" /></div>}
      <div className="columns">{['National', 'International'].map((s) => <section key={s}><h2>{s}</h2>
        {found.filter((o) => o.scope === s).map((o) => <article key={o.id}><h3>{o.title}</h3><p><b>{o.status || 'Deadline: ' + o.deadline}</b>{o.next_round && <><br />{o.next_round}</>}<br />Requirements: {o.needs}<br />{o.cost}</p>{o.link && <a className="btn line" href={o.link} target="_blank" rel="noreferrer">Open official page</a>}<Social id={o.id} data={data} refresh={refresh} needLogin={needLogin} /></article>)}
        {!found.some((o) => o.scope === s) && <p>Nothing here yet.</p>}
      </section>)}</div>
    </main>
  )
}
// make emails and Telegram or web addresses clickable
const contact = (v) => /^\S+@\S+\.\S+$/.test(v) ? <a href={'mailto:' + v}>{v}</a>
  : /^(https?:\/\/|t\.me\/|www\.)\S+$/i.test(v) ? <a href={/^http/i.test(v) ? v : 'https://' + v} target="_blank" rel="noreferrer">{v}</a> : v
const art = (file) => 'https://commons.wikimedia.org/wiki/Special:FilePath/' + encodeURIComponent(file) + '?width=960'
const gallery = [art('Van_Gogh_-_Starry_Night_-_Google_Art_Project.jpg'), art('Vincent_Willem_van_Gogh_127.jpg'), art('Johannes Vermeer (1632-1675) - The Girl With The Pearl Earring (1665).jpg'), art('Vincent_van_Gogh_-_Starry_Night_-_Google_Art_Project.jpg')]
const boards = {
  clubs: { a: 'Find your', b: 'people', sub: 'Student clubs and initiatives, and how to join them.', list: 'clubs', add: 'Add your club', hint: 'How to join (club email or Telegram group)', art: ['people', 'flag', 'megaphone', 'puzzle', 'bulb'],
    cards: [['/pics/s1.jpg', 'Nazareth School clubs', 'Who we are and how to join by email or Telegram.'], ['/pics/s7.jpg', 'Your club', 'A short story, photos and a join link.'], ['/pics/s3.jpg', 'Student initiative', 'What it does and who can register.']] },
  works: { a: 'Show your', b: 'work', sub: 'Share art, code and inventions. Cheer each other on.', list: 'works', add: 'Share your work', hint: 'Link to your project', art: ['palette', 'brush', 'camera', 'robot', 'code', 'music'],
    cards: [[art('Van_Gogh_-_Starry_Night_-_Google_Art_Project.jpg'), 'The Starry Night', 'Vincent van Gogh'], [art('Vincent_Willem_van_Gogh_127.jpg'), 'Sunflowers', 'Vincent van Gogh'], [art('Johannes Vermeer (1632-1675) - The Girl With The Pearl Earring (1665).jpg'), 'Girl with a Pearl Earring', 'Johannes Vermeer']] },
}
export function Board({ type, data, refresh, needLogin }) {
  const c = boards[type]
  const empty = { title: '', text: '', join: '', link: '', image: '' }
  const [f, setF] = useState(empty)
  const [params] = useSearchParams()
  const [show, setShow] = useState(params.has('add'))
  const [err, setErr] = useState('')
  useEffect(() => { if (params.has('add') && !data.me) needLogin() }, [])
  const open = () => { if (!data.me) { setShow(true); needLogin() } else setShow(!show) }
  // shrink the picture so it fits in browser storage
  const pick = async (file) => {
    if (!file) return
    try {
      const img = await createImageBitmap(file), k = Math.min(1, 800 / img.width)
      const canvas = Object.assign(document.createElement('canvas'), { width: img.width * k, height: img.height * k })
      canvas.getContext('2d').drawImage(img, 0, 0, canvas.width, canvas.height)
      setF((v) => ({ ...v, image: canvas.toDataURL('image/jpeg', 0.8) })); setErr('')
    } catch { setErr('That file is not a picture.') }
  }
  const submit = async (e) => {
    e.preventDefault()
    try { await api.add(c.list, f); setF(empty); setShow(false); setErr('Sent. It appears to others after approval.'); await refresh() } catch (x) { setErr(x.message) }
  }
  const set = (key) => (e) => setF({ ...f, [key]: e.target.value })
  const mine = data[c.list]
  return (
    <main className={'page ' + type}>
      {type === 'works' && <div className="collage" aria-hidden="true">{Array.from({ length: 24 }, (_, i) => <img key={i} src={gallery[(i + Math.floor(i / 6)) % 4]} alt="" />)}</div>}
      {type === 'clubs' ? <Pencils /> : <Sketches names={c.art} />}
      <h1>{c.a} <em>{c.b}</em></h1>
      <p className="sub">{c.sub}</p>
      <button className="btn story" onClick={open}>{c.add}</button>
      {show && data.me && <form className="add" onSubmit={submit}>
        <input required maxLength="100" aria-label="Name" placeholder={type === 'clubs' ? 'Club or initiative name' : 'Name of your work'} value={f.title} onChange={set('title')} />
        <textarea required rows="5" maxLength="2000" aria-label="Description" placeholder={type === 'clubs' ? 'Tell students what your club does' : 'Tell us about your work'} value={f.text} onChange={set('text')} />
        {type === 'clubs' && <input required aria-label="How to join" placeholder="How to join (club email or Telegram group)" value={f.join} onChange={set('join')} />}
        <input aria-label="Link" placeholder="Link (optional)" value={f.link} onChange={set('link')} />
        <label className="upload">Photo (optional)<input type="file" accept="image/*" onChange={(e) => pick(e.target.files[0])} /></label>
        {f.image && <img className="posted" src={f.image} alt="Your preview" />}
        {err && <p role="alert">{err}</p>}
        <button className="btn dark">Post</button>
      </form>}
      {err && !show && <p role="status">{err}</p>}
      <div className="grid three">
        {mine.map((x) => <article key={x.id}>
          {x.image && <div className="frame"><img src={x.image} alt={x.title} /></div>}
          <h3>{x.title}</h3>{x.waiting && <small>Waiting for approval</small>}
          {x.text && <p className="words">{x.text}</p>}
          {x.join && <p><b>How to join: </b>{contact(x.join)}</p>}
          {x.link && <a className="btn line" href={x.link} target="_blank" rel="noreferrer">Open link</a>}
          <Social id={'post-' + x.id} data={data} refresh={refresh} needLogin={needLogin} />
        </article>)}
        {c.cards.map(([src, title, text]) => <article key={title}>
          <div className="frame"><img src={src} alt={title} /></div>
          <h3>{title}</h3><p>{type === 'works' ? text + ' · famous example' : text}</p><Social id={title} data={data} refresh={refresh} needLogin={needLogin} />
        </article>)}
      </div>
    </main>
  )
}
