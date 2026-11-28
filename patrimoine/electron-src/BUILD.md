# Générer Patrimoine.exe (Windows 64 bits)

Patrimoine.exe est une application Electron : une vraie fenêtre de logiciel,
sans navigateur, avec l'application dans un seul exécutable.

## Reconstruire l'exe (depuis n'importe quel OS)

```bash
npm install --no-audit --no-fund electron @electron/packager
npx electron-packager . Patrimoine --platform=win32 --arch=x64 \
  --out=dist --overwrite --electron-version=$(node -p "require('electron/package.json').version")
```

Copier ensuite `index.html` et `icon-512.png` (renommé `icon.png`) dans le
dossier de l'application avant packaging, ou utiliser le dossier `app/` de ce
dépôt comme source.

## Pourquoi l'exécutable est-il volumineux ?

L'exe embarque Chromium + Node.js (~260 Mo décompressé, ~106 Mo en ZIP) :
c'est le prix d'un vrai logiciel autonome. La version `Lancer-Patrimoine.bat`
reste disponible et ne pèse que 90 Ko.
