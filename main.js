const { app, BrowserWindow } = require('electron');
const path = require('path');
const { autoUpdater } = require("electron-updater");

let introWindow;
let loginWindow;

function createIntroWindow() {
    introWindow = new BrowserWindow({
        width: 800,
        height: 600,
        frame: false,
        fullscreen: true,
        alwaysOnTop: true,
        show: false,
        webPreferences: {
            preload: path.join(__dirname, 'preload.js')
        }
    });

    introWindow.loadFile(path.join(__dirname, 'intro', 'intro.html'));

    introWindow.once('ready-to-show', () => {
        introWindow.show();
    });

    // 7 секундийн дараа login руу шилжинэ
    setTimeout(() => {
        if (introWindow) {
            introWindow.close();
        }
        createLoginWindow();
    }, 7000);
}

function createLoginWindow() {
    loginWindow = new BrowserWindow({
        width: 1280,
        height: 800,
        show: false,
        webPreferences: {
            preload: path.join(__dirname, 'preload.js')
        }
    });

    // React build-ийг ачаалж байна
    loginWindow.loadFile(path.join(__dirname, 'build', 'index.html'));

    loginWindow.once('ready-to-show', () => {
        loginWindow.show();
    });
}

app.whenReady().then(() => {
    createIntroWindow();
        autoUpdater.checkForUpdatesAndNotify();
});

app.on('window-all-closed', () => {
    app.quit();
});