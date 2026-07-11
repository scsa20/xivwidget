# --- build stage ---
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

COPY *.csproj ./
RUN dotnet restore

COPY . .
RUN dotnet publish -c Release -o /app/bin --no-restore

# --- runtime stage ---
FROM mcr.microsoft.com/dotnet/runtime:10.0

# App binaries live here, separate from the data directory.
COPY --from=build /app/bin /app/bin

# Keep the writable database/data directory separate from the app binaries.
WORKDIR /app/data
VOLUME ["/app/data"]

ENTRYPOINT ["dotnet", "/app/bin/xivwidget.dll"]