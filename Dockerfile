# Stage 1: Base
FROM mcr.microsoft.com/dotnet/aspnet:6.0 AS base

ARG ENV_VAR=Development
ENV ASPNETCORE_ENVIRONMENT=${ENV_VAR}

WORKDIR /app

EXPOSE 80
EXPOSE 443


# Stage 2: Build
FROM mcr.microsoft.com/dotnet/sdk:6.0 AS build

WORKDIR /src

COPY ["Equinox.sln", "."]
COPY . .

RUN dotnet restore "Equinox.sln"

RUN dotnet build "Equinox.sln" --configuration Release


# Stage 3: Publish
FROM build AS publish

RUN dotnet publish "Equinox.sln" --configuration Release --output /app/publish


# Stage 4: Final
FROM base AS final

WORKDIR /app

COPY --from=publish /app/publish .

ENTRYPOINT ["dotnet", "Equinox.UI.Web.dll"]
```