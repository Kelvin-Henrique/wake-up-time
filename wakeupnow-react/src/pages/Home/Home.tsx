import { useNavigate } from 'react-router-dom'
import { useAuth } from '../../contexts/AuthContext'
import './Home.css'

export function Home() {
  const navigate = useNavigate()
  const { user } = useAuth()

  return (
    <div className="home-page">
      {/* Hero */}
      <div className="home-hero">
        <div className="home-hero-bg">
          <div className="hex-grid" />
          <div className="home-glow" />
        </div>

        <div className="home-hero-content">
          <div className="home-tag">
            <span className="tag-silver">🎬 Plataforma de Vídeos</span>
          </div>

          <h1 className="home-headline">
            WAKE UP NOW
            <span className="home-headline-sub">
              Olá, {user?.nome}! Desperte o seu potencial.
            </span>
          </h1>

          <p className="home-description">
            Acesse conteúdo exclusivo organizado por temas e módulos.
            Aprenda no seu ritmo, com qualidade profissional e suporte dedicado.
          </p>

          <div className="home-cta-group">
            <button className="btn btn-primary btn-lg" onClick={() => navigate('/videos')}>
              ▶ Ver Conteúdos
            </button>
            <button className="btn btn-outline btn-lg" onClick={() => navigate('/upload')}>
              ⬆ Fazer Upload
            </button>
          </div>

          <div className="home-stats">
            <div className="home-stat"><strong>120+</strong><span>Vídeos</span></div>
            <div className="home-stat-divider" />
            <div className="home-stat"><strong>8</strong><span>Módulos</span></div>
            <div className="home-stat-divider" />
            <div className="home-stat"><strong>3.400+</strong><span>Alunos</span></div>
          </div>
        </div>
      </div>

      {/* Features */}
      <div className="home-features">
        <div className="section-heading">
          <h2>Por que escolher a plataforma?</h2>
          <p>Tudo que você precisa para evoluir, em um só lugar.</p>
        </div>

        <div className="features-grid">
          {[
            { icon: '🎯', title: 'Conteúdo por Módulos', desc: 'Vídeos organizados por tema e módulo para uma jornada de aprendizado estruturada e progressiva.' },
            { icon: '🔒', title: 'Acesso Seguro', desc: 'Plataforma com autenticação JWT protegida. Apenas alunos cadastrados têm acesso.' },
            { icon: '📱', title: 'Multi-dispositivo', desc: 'Assista de onde quiser — desktop, tablet ou celular.' },
            { icon: '⚡', title: 'Alta Performance', desc: 'Vídeos otimizados para streaming rápido em qualquer conexão.' },
          ].map(f => (
            <div key={f.title} className="feature-card">
              <div className="feature-icon">{f.icon}</div>
              <h3>{f.title}</h3>
              <p>{f.desc}</p>
            </div>
          ))}
        </div>
      </div>
    </div>
  )
}
