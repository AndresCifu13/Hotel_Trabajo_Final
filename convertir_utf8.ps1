
# 💡 Script para convertir todos los archivos del proyecto a UTF-8 sin BOM
# 📁 Asegúrate de ejecutarlo dentro de la carpeta del proyecto

Write-Host "🔧 Convirtiendo archivos a UTF-8 sin BOM..." -ForegroundColor Cyan

Get-ChildItem -Recurse -Include *.jsp,*.html,*.css,*.js,*.xml,*.java | 
ForEach-Object {
    try {
        $content = Get-Content $_.FullName -Raw
        [System.IO.File]::WriteAllText($_.FullName, $content, (New-Object System.Text.UTF8Encoding($false)))
        Write-Host "✅ Convertido:" $_.FullName -ForegroundColor Green
    } catch {
        Write-Host "⚠️ Error al procesar:" $_.FullName -ForegroundColor Red
    }
}

Write-Host "`n✅ Conversión completa. Ahora puedes ejecutar:" -ForegroundColor Yellow
Write-Host "   mvn clean package" -ForegroundColor White
