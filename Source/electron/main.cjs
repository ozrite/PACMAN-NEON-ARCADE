// Optional native Windows/Linux wrapper. The shared game is ../index.html.
const { app, BrowserWindow, Menu, dialog } = require("electron");
const path = require("node:path");

let mainWindow;

function createWindow() {
  mainWindow = new BrowserWindow({
    width: 800,
    height: 920,
    minWidth: 560,
    minHeight: 700,
    title: "Pac-Man — Asad Rashid",
    backgroundColor: "#02030a",
    webPreferences: {
      nodeIntegration: false,
      contextIsolation: true,
      sandbox: true
    }
  });

  const invoke = (method) => () => {
    if (mainWindow) mainWindow.webContents.executeJavaScript(`window.PacMan?.${method}()`);
  };

  const template = [
    ...(process.platform === "darwin" ? [{ role: "appMenu" }] : []),
    {
      label: "Game",
      submenu: [
        { label: "New Game", accelerator: "CmdOrCtrl+N", click: invoke("newGame") },
        { label: "Pause / Resume", accelerator: "CmdOrCtrl+P", click: invoke("togglePause") },
        { label: "Mute / Unmute", click: invoke("toggleMute") },
        { type: "separator" },
        process.platform === "darwin" ? { role: "close" } : { role: "quit" }
      ]
    },
    {
      label: "Help",
      submenu: [
        { label: "How to Play, Controls & Levels", accelerator: "F1", click: invoke("toggleHelp") },
        { type: "separator" },
        { label: "About",
          click: () => dialog.showMessageBox(mainWindow, {
            type: "info",
            title: "Pac-Man Credits",
            message: "Built by Asad Rashid",
            detail: "Game: HTML, CSS & JavaScript\nDesktop: Electron & Chromium\n\nUnlimited levels. Clear all 244 pellets to advance.\nSpeed increases through Level 7; frightened duration reaches its minimum at Level 11."
          })
        }
      ]
    }
  ];

  Menu.setApplicationMenu(Menu.buildFromTemplate(template));
  mainWindow.loadFile(path.join(__dirname, "../index.html"));
  mainWindow.on("closed", () => { mainWindow = null; });
}

app.whenReady().then(() => {
  createWindow();
  app.on("activate", () => {
    if (BrowserWindow.getAllWindows().length === 0) createWindow();
  });
});

app.on("window-all-closed", () => {
  if (process.platform !== "darwin") app.quit();
});
