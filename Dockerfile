# Этап сборки
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

# Копируем исходный код проекта
COPY . .

# Восстанавливаем зависимости
RUN dotnet restore

# Публикуем приложение
RUN dotnet publish -c Release -o /app/publish --no-restore

# Этап запуска
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final
WORKDIR /app

# Копируем опубликованное приложение
COPY --from=build /app/publish .

# Render передает порт через переменную PORT
ENV ASPNETCORE_URLS=http://+:${PORT}

# Запускаем приложение
ENTRYPOINT ["dotnet", "Portfolio.dll"]