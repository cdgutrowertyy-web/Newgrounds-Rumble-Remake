import { Game } from "./game.js";
import { InputManager } from "./input.js";
import { Renderer } from "./renderer.js";
import { loadAssets } from "./fighters.js";

const shell = document.querySelector("#game-shell");
const canvas = document.querySelector("#arena");
const status = document.querySelector("#load-status");
const fullscreenButton = document.querySelector("#fullscreen");
const restartButton = document.querySelector("#restart");
const input = new InputManager(shell);

async function start() {
  try {
    const assets = await loadAssets();
    const renderer = new Renderer(canvas, assets);
    let game = new Game(renderer.resize(), assets);
    let previousTime = 0;
    let accumulator = 0;
    const fixedStep = 1000 / 60;

    status.hidden = true;

    function resize() {
      const oldWidth = game.width;
      const newWidth = renderer.resize();
      if (oldWidth !== newWidth) game.resize(newWidth);
    }

    function frame(time) {
      if (!previousTime) previousTime = time;
      accumulator += Math.min(time - previousTime, 100);
      previousTime = time;

      if (input.takeRestart()) game.reset();
      while (accumulator >= fixedStep) {
        game.step(input.read());
        accumulator -= fixedStep;
      }

      renderer.draw(game);
      requestAnimationFrame(frame);
    }

    window.addEventListener("resize", resize);
    window.addEventListener("orientationchange", resize);
    document.addEventListener("visibilitychange", () => {
      previousTime = 0;
      accumulator = 0;
    });
    restartButton.addEventListener("click", () => game.reset());
    fullscreenButton.addEventListener("click", async () => {
      if (document.fullscreenElement) {
        await document.exitFullscreen();
      } else {
        await shell.requestFullscreen();
      }
    });
    requestAnimationFrame(frame);
  } catch (error) {
    console.error("Could not load Newgrounds Rumble assets.", error);
    status.textContent = `Не удалось загрузить игру: ${error.message}`;
    status.classList.add("error");
  }
}

start();
