import { NavLink, useNavigate } from 'react-router-dom'
import { useAuth } from '../../contexts/AuthContext'
import './Sidebar.css'

export function Sidebar() {
  const { user, logout } = useAuth()
  const navigate = useNavigate()

  function handleLogout() {
    logout()
    navigate('/login')
  }

  return (
    <aside className="sidebar">
      <div className="sidebar-brand">
        <div className="brand-hex">
          <svg viewBox="0 0 80 92" fill="none" xmlns="http://www.w3.org/2000/svg">
            <polygon points="40,3 77,22.5 77,69.5 40,89 3,69.5 3,22.5"
              stroke="rgba(200,200,200,0.6)" strokeWidth="3" fill="none"/>
            <polygon points="40,9 71,26.5 71,65.5 40,83 9,65.5 9,26.5"
              stroke="rgba(200,200,200,0.25)" strokeWidth="1.5" fill="none"/>
            <rect x="22" y="52" width="24" height="10" rx="1" fill="rgba(200,200,200,0.7)"/>
            <rect x="22" y="48" width="10" height="5" rx="1" fill="rgba(200,200,200,0.7)"/>
            <rect x="22" y="61" width="3" height="5" rx="1" fill="rgba(200,200,200,0.5)"/>
            <rect x="40" y="61" width="3" height="5" rx="1" fill="rgba(200,200,200,0.5)"/>
            <circle cx="54" cy="38" r="6" stroke="rgba(200,200,200,0.6)" strokeWidth="2" fill="none"/>
            <line x1="54" y1="44" x2="54" y2="50" stroke="rgba(200,200,200,0.5)" strokeWidth="1.5"/>
            <circle cx="51" cy="52" r="1" fill="rgba(200,200,200,0.5)"/>
            <circle cx="54" cy="53" r="1" fill="rgba(200,200,200,0.5)"/>
            <circle cx="57" cy="52" r="1" fill="rgba(200,200,200,0.5)"/>
          </svg>
        </div>
        <div className="sidebar-brand-text">
          <h2>Wake Up</h2>
          <span>Now</span>
        </div>
      </div>

      <nav className="sidebar-nav">
        <span className="nav-section-label">Navegação</span>
        <NavLink to="/" className={({ isActive }) => `nav-item ${isActive ? 'active' : ''}`} end>
          <span className="nav-icon">🏠</span>
          <span>Home</span>
        </NavLink>
        <NavLink to="/videos" className={({ isActive }) => `nav-item ${isActive ? 'active' : ''}`}>
          <span className="nav-icon">▶</span>
          <span>Vídeos</span>
        </NavLink>
        <NavLink to="/upload" className={({ isActive }) => `nav-item ${isActive ? 'active' : ''}`}>
          <span className="nav-icon">⬆</span>
          <span>Upload</span>
        </NavLink>
        <NavLink to="/pagamento" className={({ isActive }) => `nav-item ${isActive ? 'active' : ''}`}>
          <span className="nav-icon">💳</span>
          <span>Pagamento</span>
        </NavLink>
      </nav>

      <div className="sidebar-footer">
        {user && (
          <div className="sidebar-user">
            <div className="user-avatar">
              {user.nome.charAt(0).toUpperCase()}{user.sobrenome.charAt(0).toUpperCase()}
            </div>
            <div className="user-info">
              <span className="user-name">{user.nome} {user.sobrenome}</span>
              <span className="user-email">{user.email}</span>
            </div>
          </div>
        )}
        <button className="btn-logout" onClick={handleLogout}>
          <span>⎋</span> Sair
        </button>
      </div>
    </aside>
  )
}
