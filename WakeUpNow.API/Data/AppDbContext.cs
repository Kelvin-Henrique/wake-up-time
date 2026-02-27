using Microsoft.EntityFrameworkCore;
using WakeUpNow.API.Entities;

namespace WakeUpNow.API.Data;

public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options) { }

    public DbSet<User> Users { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);

        modelBuilder.Entity<User>(entity =>
        {
            entity.ToTable("users");

            entity.HasKey(u => u.Id);
            entity.Property(u => u.Id).HasColumnName("id").UseIdentityColumn();

            entity.Property(u => u.Nome)
                  .HasColumnName("nome")
                  .HasMaxLength(100)
                  .IsRequired();

            entity.Property(u => u.Sobrenome)
                  .HasColumnName("sobrenome")
                  .HasMaxLength(100)
                  .IsRequired();

            entity.Property(u => u.Email)
                  .HasColumnName("email")
                  .HasMaxLength(200)
                  .IsRequired();

            entity.HasIndex(u => u.Email).IsUnique();

            entity.Property(u => u.SenhaHash)
                  .HasColumnName("senha_hash")
                  .HasMaxLength(255)
                  .IsRequired();

            entity.Property(u => u.Whatsapp)
                  .HasColumnName("whatsapp")
                  .HasMaxLength(20);

            entity.Property(u => u.Cpf)
                  .HasColumnName("cpf")
                  .HasMaxLength(14);

            entity.HasIndex(u => u.Cpf).IsUnique();

            entity.Property(u => u.Ativo)
                  .HasColumnName("ativo")
                  .HasDefaultValue(true);

            entity.Property(u => u.CriadoEm)
                  .HasColumnName("criado_em")
                  .HasDefaultValueSql("NOW()");

            entity.Property(u => u.AtualizadoEm)
                  .HasColumnName("atualizado_em");
        });
    }
}
