using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using WakeUpNow.API.Interfaces;
using WakeUpNow.API.ViewModels;

namespace WakeUpNow.API.Controllers;

[ApiController]
[Route("api/[controller]")]
[Authorize]
public class UserController : ControllerBase
{
    private readonly IUserRepository _userRepository;

    public UserController(IUserRepository userRepository)
    {
        _userRepository = userRepository;
    }

    /// <summary>Lista todos os usuários ativos.</summary>
    [HttpGet]
    public async Task<IActionResult> GetAll()
    {
        var users = await _userRepository.GetAllAsync();
        var result = users.Select(u => new UserViewModel
        {
            Id = u.Id,
            Nome = u.Nome,
            Sobrenome = u.Sobrenome,
            Email = u.Email,
            Whatsapp = u.Whatsapp,
            Cpf = u.Cpf,
            Ativo = u.Ativo,
            CriadoEm = u.CriadoEm
        });
        return Ok(result);
    }

    /// <summary>Busca usuário por ID.</summary>
    [HttpGet("{id:int}")]
    public async Task<IActionResult> GetById(int id)
    {
        var user = await _userRepository.GetByIdAsync(id);
        if (user is null) return NotFound(new { message = "Usuário não encontrado." });

        return Ok(new UserViewModel
        {
            Id = user.Id,
            Nome = user.Nome,
            Sobrenome = user.Sobrenome,
            Email = user.Email,
            Whatsapp = user.Whatsapp,
            Cpf = user.Cpf,
            Ativo = user.Ativo,
            CriadoEm = user.CriadoEm
        });
    }

    /// <summary>Desativa (soft delete) um usuário.</summary>
    [HttpDelete("{id:int}")]
    public async Task<IActionResult> Delete(int id)
    {
        var success = await _userRepository.DeleteAsync(id);
        if (!success) return NotFound(new { message = "Usuário não encontrado." });
        return NoContent();
    }
}
