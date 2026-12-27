import { useCallback, useEffect, useState } from 'react'
import { Routes, Route, Link, NavLink, useLocation } from 'react-router-dom'
import { api, empty } from './lib/api.js'
import { Logo } from './art.jsx'
import Home from './Home.jsx'
import { Explore, Board } from './Pages.jsx'

function Auth({ close }) {
  const [join, setJoin] = useState(true)
  const [msg, setMsg] = useState('')
  const [busy, setBusy] = useState(false)
  const submit = async (e) => {
    e.preventDefault()
    const f = new FormData(e.target)
    setBusy(true); setMsg('')
    try {
      const res = join ? await api.signUp(f.get('name'), f.get('email'), f.get('password')) : await api.logIn(f.get('email'), f.get('password'))
      if (res.session) close(); else setMsg('Check your email to confirm your account, then log in.')
    } catch (x) { setMsg(x.message) }
    setBusy(false)
  }
  return (
    <div className="modal"><form onSubmit={submit}>
      <h2>{join ? 'Join OppHub' : 'Welcome back'}</h2>
      {join && <input name="name" required placeholder="Full name" aria-label="Full name" />}
      <input name="email" type="email" required placeholder="Email" aria-label="Email" />
      <input name="password" type="password" required minLength="8" placeholder="Password (8 or more)" aria-label="Password" />
      {msg && <p role="alert">{msg}</p>}
      <button className="btn dark" disabled={busy}>{join ? 'Create account' : 'Log in'}</button>
      <button type="button" className="btn line" onClick={() => { setJoin(!join); setMsg('') }}>{join ? 'I have an account' : 'I am new'}</button>
      <button type="button" className="btn line" onClick={close}>Close</button>
    </form></div>
  )
}

export default function App() {
  const [data, setData] = useState(empty)
  const [auth, setAuth] = useState(false)
  const [error, setError] = useState('')
  const refresh = useCallback(() => api.load().then((d) => { setData(d); setError('') }).catch((e) => setError(e.message)), [])
  useEffect(() => { refresh(); const sub = api.watch(refresh); return () => sub.unsubscribe() }, [refresh])
  // load fresh data when a student changes page or comes back to the tab
  const { pathname } = useLocation()
  useEffect(() => { refresh() }, [pathname, refresh])
  useEffect(() => { window.addEventListener('focus', refresh); return () => window.removeEventListener('focus', refresh) }, [refresh])
  const needLogin = () => setAuth(true)
  const page = { data, refresh, needLogin }
  return (
    <>
      <header><Link to="/" className="logo"><Logo />Opp<span>Hub</span></Link>
        <nav><NavLink to="/">Opportunities</NavLink><NavLink to="/clubs">Clubs</NavLink><NavLink to="/showcase">Show your work</NavLink>
          <button className="btn line" onClick={() => (data.me ? api.logOut() : needLogin())}>{data.me ? 'Log out' : 'Sign up'}</button></nav></header>
      {error && <p role="alert" style={{ textAlign: 'center' }}>Could not load: {error}</p>}
      <Routes>
        <Route path="/" element={<Home data={data} />} />
        <Route path="/explore/:kind" element={<Explore {...page} />} />
        <Route path="/clubs" element={<Board key="c" type="clubs" {...page} />} />
        <Route path="/showcase" element={<Board key="w" type="works" {...page} />} />
      </Routes>
      {auth && <Auth close={() => setAuth(false)} />}
    </>
  )
}
