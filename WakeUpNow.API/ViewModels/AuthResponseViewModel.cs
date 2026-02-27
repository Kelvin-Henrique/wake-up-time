namespace WakeUpNow.API.ViewModels;

public class AuthResponseViewModel
{
    public string Token { get; set; } = string.Empty;
    public UserViewModel User { get; set; } = null!;
    public DateTime Expiracao { get; set; }
}
