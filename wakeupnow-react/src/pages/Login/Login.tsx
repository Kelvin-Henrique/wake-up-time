import { useState, FormEvent } from 'react'
import { useNavigate } from 'react-router-dom'
import { useAuth } from '../../contexts/AuthContext'
import './Login.css'

type Tab = 'login' | 'register'

function getPasswordStrength(password: string): { score: number; label: string; cls: string } {
  if (!password) return { score: 0, label: '', cls: '' }
  const hasLen = password.length >= 8
  const hasUpp = /[A-Z]/.test(password)
  const hasNum = /\d/.test(password)
  const hasSpc = /[^a-zA-Z0-9]/.test(password)
  const score = [hasLen, hasUpp, hasNum, hasSpc].filter(Boolean).length
  if (score <= 1) return { score: 25, label: 'Fraca', cls: 'weak' }
  if (score <= 3) return { score: 65, label: 'Média', cls: 'medium' }
  return { score: 100, label: 'Forte', cls: 'strong' }
}

function maskCPF(value: string): string {
  let v = value.replace(/\D/g, '').slice(0, 11)
  if (v.length > 9) v = v.replace(/(\d{3})(\d{3})(\d{3})(\d+)/, '$1.$2.$3-$4')
  else if (v.length > 6) v = v.replace(/(\d{3})(\d{3})(\d+)/, '$1.$2.$3')
  else if (v.length > 3) v = v.replace(/(\d{3})(\d+)/, '$1.$2')
  return v
}

export function Login() {
  const navigate = useNavigate()
  const { login, register, isLoading } = useAuth()

  const [tab, setTab] = useState<Tab>('login')
  const [error, setError] = useState('')

  // ── Login fields ──
  const [loginEmail, setLoginEmail] = useState('')
  const [loginSenha, setLoginSenha] = useState('')
  const [showLoginSenha, setShowLoginSenha] = useState(false)

  // ── Register fields ──
  const [nome, setNome] = useState('')
  const [sobrenome, setSobrenome] = useState('')
  const [regEmail, setRegEmail] = useState('')
  const [whatsapp, setWhatsapp] = useState('')
  const [cpf, setCpf] = useState('')
  const [regSenha, setRegSenha] = useState('')
  const [regSenha2, setRegSenha2] = useState('')
  const [showRegSenha, setShowRegSenha] = useState(false)
  const [terms, setTerms] = useState(false)

  const strength = getPasswordStrength(regSenha)

  async function handleLogin(e: FormEvent) {
    e.preventDefault()
    setError('')
    try {
      await login({ email: loginEmail, senha: loginSenha })
      navigate('/')
    } catch (err: any) {
      setError(err.response?.data?.message ?? 'Erro ao fazer login. Tente novamente.')
    }
  }

  async function handleRegister(e: FormEvent) {
    e.preventDefault()
    setError('')
    if (regSenha !== regSenha2) { setError('As senhas não conferem.'); return }
    if (!terms) { setError('Aceite os termos para continuar.'); return }
    try {
      await register({
        nome,
        sobrenome,
        email: regEmail,
        senha: regSenha,
        confirmarSenha: regSenha2,
        whatsapp: whatsapp || undefined,
        cpf: cpf || undefined,
      })
      navigate('/')
    } catch (err: any) {
      setError(err.response?.data?.message ?? 'Erro ao criar conta. Tente novamente.')
    }
  }

  return (
    <div className="auth-page">
      <div className="auth-bg">
        <div className="auth-glow auth-glow-1" />
        <div className="auth-glow auth-glow-2" />
      </div>

      <div className="auth-container">
        {/* Logo */}
        <div className="auth-logo">
          <svg viewBox="0 0 80 92" fill="none" xmlns="http://www.w3.org/2000/svg" width="56" height="64">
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
          <div className="auth-logo-text">
            <span className="auth-logo-title">WAKE UP</span>
            <span className="auth-logo-sub">NOW</span>
          </div>
        </div>

        <div className="auth-card">
          {/* Tabs */}
          <div className="auth-tabs">
            <button
              className={`auth-tab ${tab === 'login' ? 'active' : ''}`}
              onClick={() => { setTab('login'); setError('') }}
            >
              Já tenho conta
            </button>
            <button
              className={`auth-tab ${tab === 'register' ? 'active' : ''}`}
              onClick={() => { setTab('register'); setError('') }}
            >
              Criar Conta
            </button>
          </div>

          {/* Error */}
          {error && (
            <div className="auth-error">
              <span>⚠</span> {error}
            </div>
          )}

          {/* ── LOGIN FORM ── */}
          {tab === 'login' && (
            <form className="auth-form" onSubmit={handleLogin}>
              <div className="auth-heading">
                <h1>Bem-vindo de volta</h1>
                <p>Entre com seus dados para acessar a plataforma.</p>
              </div>

              <div className="form-group">
                <label className="form-label">E-mail</label>
                <input
                  type="email"
                  className="form-input"
                  placeholder="seu@email.com"
                  value={loginEmail}
                  onChange={e => setLoginEmail(e.target.value)}
                  required
                  autoFocus
                />
              </div>

              <div className="form-group">
                <label className="form-label">Senha</label>
                <div className="input-password-wrap">
                  <input
                    type={showLoginSenha ? 'text' : 'password'}
                    className="form-input"
                    placeholder="Sua senha"
                    value={loginSenha}
                    onChange={e => setLoginSenha(e.target.value)}
                    required
                  />
                  <button
                    type="button"
                    className="password-toggle"
                    onClick={() => setShowLoginSenha(v => !v)}
                  >
                    {showLoginSenha ? '🙈' : '👁'}
                  </button>
                </div>
              </div>

              <div className="forgot-link-wrap">
                <a href="#" className="forgot-link">Esqueci minha senha</a>
              </div>

              <button type="submit" className="btn btn-primary btn-block" disabled={isLoading}>
                {isLoading ? 'Entrando...' : 'Entrar na Plataforma'}
              </button>
            </form>
          )}

          {/* ── REGISTER FORM ── */}
          {tab === 'register' && (
            <form className="auth-form" onSubmit={handleRegister}>
              <div className="auth-heading">
                <h1>Criar Conta</h1>
                <p>Preencha seus dados para acessar a plataforma Wake Up Now.</p>
              </div>

              <div className="form-row">
                <div className="form-group">
                  <label className="form-label">Nome <span className="required">*</span></label>
                  <input
                    type="text"
                    className="form-input"
                    placeholder="Seu nome"
                    value={nome}
                    onChange={e => setNome(e.target.value)}
                    required
                  />
                </div>
                <div className="form-group">
                  <label className="form-label">Sobrenome <span className="required">*</span></label>
                  <input
                    type="text"
                    className="form-input"
                    placeholder="Seu sobrenome"
                    value={sobrenome}
                    onChange={e => setSobrenome(e.target.value)}
                    required
                  />
                </div>
              </div>

              <div className="form-group">
                <label className="form-label">E-mail <span className="required">*</span></label>
                <input
                  type="email"
                  className="form-input"
                  placeholder="seu@email.com"
                  value={regEmail}
                  onChange={e => setRegEmail(e.target.value)}
                  required
                />
              </div>

              <div className="form-row">
                <div className="form-group">
                  <label className="form-label">WhatsApp</label>
                  <input
                    type="tel"
                    className="form-input"
                    placeholder="(11) 99999-9999"
                    value={whatsapp}
                    onChange={e => setWhatsapp(e.target.value)}
                  />
                </div>
                <div className="form-group">
                  <label className="form-label">CPF <span className="required">*</span></label>
                  <input
                    type="text"
                    className="form-input"
                    placeholder="000.000.000-00"
                    maxLength={14}
                    value={cpf}
                    onChange={e => setCpf(maskCPF(e.target.value))}
                    required
                  />
                </div>
              </div>

              <div className="form-row">
                <div className="form-group">
                  <label className="form-label">Senha <span className="required">*</span></label>
                  <div className="input-password-wrap">
                    <input
                      type={showRegSenha ? 'text' : 'password'}
                      className="form-input"
                      placeholder="Mín. 8 caracteres"
                      value={regSenha}
                      onChange={e => setRegSenha(e.target.value)}
                      required
                    />
                    <button
                      type="button"
                      className="password-toggle"
                      onClick={() => setShowRegSenha(v => !v)}
                    >
                      {showRegSenha ? '🙈' : '👁'}
                    </button>
                  </div>
                </div>
                <div className="form-group">
                  <label className="form-label">Confirmar Senha <span className="required">*</span></label>
                  <div className="input-password-wrap">
                    <input
                      type="password"
                      className="form-input"
                      placeholder="Repita a senha"
                      value={regSenha2}
                      onChange={e => setRegSenha2(e.target.value)}
                      required
                    />
                  </div>
                </div>
              </div>

              {/* Força da senha */}
              {regSenha && (
                <div className="password-strength-wrap">
                  <div className="strength-bar">
                    <div
                      className={`strength-fill ${strength.cls}`}
                      style={{ width: `${strength.score}%` }}
                    />
                  </div>
                  <span className={`strength-label ${strength.cls}`}>{strength.label}</span>
                </div>
              )}

              <div className="form-check">
                <input
                  type="checkbox"
                  id="terms"
                  checked={terms}
                  onChange={e => setTerms(e.target.checked)}
                />
                <label htmlFor="terms">
                  Concordo com os <a href="#" className="link-silver">Termos de Uso</a> e{' '}
                  <a href="#" className="link-silver">Política de Privacidade</a>
                </label>
              </div>

              <button type="submit" className="btn btn-primary btn-block" disabled={isLoading}>
                {isLoading ? 'Criando conta...' : '🚀 Criar Conta Agora'}
              </button>
            </form>
          )}
        </div>
      </div>
    </div>
  )
}
