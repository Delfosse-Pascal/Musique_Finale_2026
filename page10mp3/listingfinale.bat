@echo off
setlocal enabledelayedexpansion

REM Première étape : renommer les fichiers MP3
for %%f in (*.mp3) do (
    set "fichier=%%f"
    
    REM Remplacer les espaces par _
    set "fichier=!fichier: =_!"
    
    REM Remplacer les caractères accentués
    set "fichier=!fichier:é=e!"
    set "fichier=!fichier:è=e!"
    set "fichier=!fichier:ê=e!"
    set "fichier=!fichier:à=a!"
    set "fichier=!fichier:â=a!"
    set "fichier=!fichier:î=i!"
    set "fichier=!fichier:ï=i!"
    set "fichier=!fichier:ô=o!"
    set "fichier=!fichier:û=u!"
    set "fichier=!fichier:ù=u!"
    set "fichier=!fichier:ç=c!"
    
    REM Remplacer les autres caractères spéciaux par _
    set "fichier=!fichier:á=_!"
    set "fichier=!fichier:ä=_!"
    set "fichier=!fichier:ë=_!"
    set "fichier=!fichier:ö=_!"
    set "fichier=!fichier:ü=_!"
    
    REM Renommer le fichier si nécessaire
    if not "!fichier!"=="%%f" ren "%%f" "!fichier!"
)

REM Deuxième étape : créer le listing
dir /b *.mp3 > mp3_listing.txt

REM Ajouter des apostrophes au début et fin de chaque ligne
for /f "tokens=*" %%a in (mp3_listing.txt) do (
    echo '%%a', >> mp3_listing_temp.txt
)

REM Remplacer le fichier original par le fichier modifié
move /y mp3_listing_temp.txt mp3_listing.txt > nul

echo Liste des fichiers MP3 enregistrée dans mp3_listing.txt

endlocal
exit