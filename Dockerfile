FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY src/LoginApp/LoginApp.csproj LoginApp/
RUN dotnet restore LoginApp/LoginApp.csproj
COPY src/LoginApp/ LoginApp/
RUN dotnet publish LoginApp/LoginApp.csproj -c Release -o /app

FROM mcr.microsoft.com/dotnet/aspnet:8.0
WORKDIR /app
COPY --from=build /app .
EXPOSE 8080
ENTRYPOINT ["dotnet", "LoginApp.dll"]
