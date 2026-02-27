import { BrowserRouter, Routes, Route, Navigate } from 'react-router-dom'
import { ReactNode } from 'react'
import { AuthProvider, useAuth } from './contexts/AuthContext'
import { Sidebar } from './components/Sidebar/Sidebar'
import { Login } from './pages/Login/Login'
import { Home } from './pages/Home/Home'

// ── Guarda de rota autenticada ──
function ProtectedRoute({ children }: { children: ReactNode }) {
  const { isAuthenticated } = useAuth()
  return isAuthenticated ? <>{children}</> : <Navigate to="/login" replace />
}

// ── Layout com Sidebar ──
function AppLayout({ children }: { children: ReactNode }) {
  return (
    <div className="app-shell">
      <Sidebar />
      <main className="main-content">{children}</main>
    </div>
  )
}

function AppRoutes() {
  const { isAuthenticated } = useAuth()

  return (
    <Routes>
      {/* Rota pública */}
      <Route
        path="/login"
        element={isAuthenticated ? <Navigate to="/" replace /> : <Login />}
      />

      {/* Rotas protegidas */}
      <Route
        path="/"
        element={
          <ProtectedRoute>
            <AppLayout>
              <Home />
            </AppLayout>
          </ProtectedRoute>
        }
      />

      {/* Páginas futuras — adicionar conforme necessário */}
      <Route path="/videos" element={<ProtectedRoute><AppLayout><div style={{padding:'48px'}}><h2 style={{fontFamily:'var(--font-display)',fontSize:'28px'}}>Vídeos</h2><p style={{color:'var(--text-secondary)',marginTop:'8px'}}>Em desenvolvimento.</p></div></AppLayout></ProtectedRoute>} />
      <Route path="/upload" element={<ProtectedRoute><AppLayout><div style={{padding:'48px'}}><h2 style={{fontFamily:'var(--font-display)',fontSize:'28px'}}>Upload</h2><p style={{color:'var(--text-secondary)',marginTop:'8px'}}>Em desenvolvimento.</p></div></AppLayout></ProtectedRoute>} />
      <Route path="/pagamento" element={<ProtectedRoute><AppLayout><div style={{padding:'48px'}}><h2 style={{fontFamily:'var(--font-display)',fontSize:'28px'}}>Pagamento</h2><p style={{color:'var(--text-secondary)',marginTop:'8px'}}>Em desenvolvimento.</p></div></AppLayout></ProtectedRoute>} />

      {/* Fallback */}
      <Route path="*" element={<Navigate to="/" replace />} />
    </Routes>
  )
}

export default function App() {
  return (
    <BrowserRouter>
      <AuthProvider>
        <AppRoutes />
      </AuthProvider>
    </BrowserRouter>
  )
}
