FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

COPY src/BillingTracker.Api/*.csproj src/BillingTracker.Api/
COPY src/BillingTracker.Application/*.csproj src/BillingTracker.Application/
COPY src/BillingTracker.Infrastructure/*.csproj src/BillingTracker.Infrastructure/

RUN dotnet restore src/BillingTracker.Api/BillingTracker.Api.csproj

COPY . .

RUN dotnet publish src/BillingTracker.Api/BillingTracker.Api.csproj \
    -c Release \
    -o /app/publish \
    --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS runtime
WORKDIR /app

COPY --from=build /app/publish .

EXPOSE 8080
ENTRYPOINT ["dotnet", "BillingTracker.Api.dll"]