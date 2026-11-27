# syntax=docker/dockerfile:1

FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /source

COPY ["Directory.Build.props", "."]
COPY ["Directory.Packages.props", "."]
COPY ["Nexovant.InsuranceCRM.sln", "."]
COPY ["src/Nexovant.InsuranceCRM.Api/Nexovant.InsuranceCRM.Api.csproj", "src/Nexovant.InsuranceCRM.Api/"]
COPY ["src/Nexovant.InsuranceCRM.Application/Nexovant.InsuranceCRM.Application.csproj", "src/Nexovant.InsuranceCRM.Application/"]
COPY ["src/Nexovant.InsuranceCRM.Domain/Nexovant.InsuranceCRM.Domain.csproj", "src/Nexovant.InsuranceCRM.Domain/"]
COPY ["src/Nexovant.InsuranceCRM.Infrastructure/Nexovant.InsuranceCRM.Infrastructure.csproj", "src/Nexovant.InsuranceCRM.Infrastructure/"]
COPY ["src/Nexovant.InsuranceCRM.Shared/Nexovant.InsuranceCRM.Shared.csproj", "src/Nexovant.InsuranceCRM.Shared/"]
COPY ["src/Nexovant.InsuranceCRM.Web/Nexovant.InsuranceCRM.Web.csproj", "src/Nexovant.InsuranceCRM.Web/"]
RUN dotnet restore "Nexovant.InsuranceCRM.sln"

COPY . .
RUN dotnet publish "src/Nexovant.InsuranceCRM.Api/Nexovant.InsuranceCRM.Api.csproj" \
    --configuration Release \
    --no-restore \
    --output /app/api
RUN dotnet publish "src/Nexovant.InsuranceCRM.Web/Nexovant.InsuranceCRM.Web.csproj" \
    --configuration Release \
    --no-restore \
    --output /app/web

FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS api-final
WORKDIR /app
COPY --from=build /app/api .
USER $APP_UID
EXPOSE 8080
ENTRYPOINT ["dotnet", "Nexovant.InsuranceCRM.Api.dll"]

FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS web-final
WORKDIR /app
COPY --from=build /app/web .
USER $APP_UID
EXPOSE 8080
ENTRYPOINT ["dotnet", "Nexovant.InsuranceCRM.Web.dll"]
