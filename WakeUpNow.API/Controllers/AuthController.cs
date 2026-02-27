using Microsoft.AspNetCore.Mvc;
using WakeUpNow.API.Entities;
using WakeUpNow.API.Interfaces;
using WakeUpNow.API.Services;
using WakeUpNow.API.ViewModels;

namespace WakeUpNow.API.Controllers;

[ApiController]
[Route("api/[controller]")]
public class AuthController : ControllerBase
{
    private readonly IUserRepository _userRepository;
    private readonly TokenService _tokenService;

    public AuthController(IUserRepository userRepository, TokenService tokenService)
    {
        _userRepository = userRepository;
        _tokenService = tokenService;
    }

    /// <summary>Login de usuário existente.</summary>
    [HttpPost("login")]
    public async Task<IActionResult> Login([FromBody] LoginViewModel model)
    {
        if (!ModelState.IsValid)
            return BadRequest(ModelState);

        var user = await _userRepository.GetByEmailAsync(model.Email);

        if (user is null || !BCrypt.Net.BCrypt.Verify(model.Senha, user.SenhaHash))
            return Unauthorized(new { message = "E-mail ou senha inválidos." });

        if (!user.Ativo)
            return Unauthorized(new { message = "Conta inativa. Entre em contato com o suporte." });

        var (token, expiracao) = _tokenService.GenerateToken(user);

        return Ok(new AuthResponseViewModel
        {
            Token = token,
            Expiracao = expiracao,
            User = MapToViewModel(user)
        });
    }

    /// <summary>Cadastro de novo usuário.</summary>
    [HttpPost("register")]
    public async Task<IActionResult> Register([FromBody] RegisterViewModel model)
    {
        if (!ModelState.IsValid)
            return BadRequest(ModelState);

        if (await _userRepository.EmailExistsAsync(model.Email))
            return Conflict(new { message = "Este e-mail já está cadastrado." });

        if (!string.IsNullOrWhiteSpace(model.Cpf) && await _userRepository.CpfExistsAsync(model.Cpf))
            return Conflict(new { message = "Este CPF já está cadastrado." });

        var user = new User
        {
            Nome = model.Nome,
            Sobrenome = model.Sobrenome,
            Email = model.Email.ToLower().Trim(),
            SenhaHash = BCrypt.Net.BCrypt.HashPassword(model.Senha),
            Whatsapp = model.Whatsapp,
            Cpf = model.Cpf,
            Ativo = true,
            CriadoEm = DateTime.UtcNow
        };

        var created = await _userRepository.CreateAsync(user);
        var (token, expiracao) = _tokenService.GenerateToken(created);

        return CreatedAtAction(nameof(Login), new AuthResponseViewModel
        {
            Token = token,
            Expiracao = expiracao,
            User = MapToViewModel(created)
        });
    }

    private static UserViewModel MapToViewModel(User user) => new()
    {
        Id = user.Id,
        Nome = user.Nome,
        Sobrenome = user.Sobrenome,
        Email = user.Email,
        Whatsapp = user.Whatsapp,
        Cpf = user.Cpf,
        Ativo = user.Ativo,
        CriadoEm = user.CriadoEm
    };
}
