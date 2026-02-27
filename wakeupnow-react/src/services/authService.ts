import api from './api'

export interface LoginPayload {
  email: string
  senha: string
}

export interface RegisterPayload {
  nome: string
  sobrenome: string
  email: string
  senha: string
  confirmarSenha: string
  whatsapp?: string
  cpf?: string
}

export interface UserData {
  id: number
  nome: string
  sobrenome: string
  email: string
  whatsapp?: string
  cpf?: string
  ativo: boolean
  criadoEm: string
}

export interface AuthResponse {
  token: string
  user: UserData
  expiracao: string
}

export const authService = {
  async login(payload: LoginPayload): Promise<AuthResponse> {
    const { data } = await api.post<AuthResponse>('/auth/login', payload)
    return data
  },

  async register(payload: RegisterPayload): Promise<AuthResponse> {
    const { data } = await api.post<AuthResponse>('/auth/register', payload)
    return data
  },

  logout() {
    localStorage.removeItem('@wakeupnow:token')
    localStorage.removeItem('@wakeupnow:user')
  },

  getStoredToken(): string | null {
    return localStorage.getItem('@wakeupnow:token')
  },

  getStoredUser(): UserData | null {
    const raw = localStorage.getItem('@wakeupnow:user')
    return raw ? JSON.parse(raw) : null
  },

  saveSession(data: AuthResponse) {
    localStorage.setItem('@wakeupnow:token', data.token)
    localStorage.setItem('@wakeupnow:user', JSON.stringify(data.user))
  },
}
