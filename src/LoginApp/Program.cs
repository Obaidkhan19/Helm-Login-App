var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.UseDefaultFiles();
app.UseStaticFiles();

app.MapGet("/health", () => Results.Ok(new { status = "healthy" }));

app.MapPost("/api/login", (LoginRequest req) =>
{
    if (req.Username == "admin" && req.Password == "123")
        return Results.Ok(new { success = true, message = "Welcome, admin!" });

    return Results.Json(new { success = false, message = "Invalid username or password" }, statusCode: 401);
});

app.Run();

record LoginRequest(string? Username, string? Password);
