const KEY_BINDINGS = {
  ArrowLeft: "left",
  KeyA: "left",
  ArrowRight: "right",
  KeyD: "right",
  ArrowUp: "jump",
  KeyW: "jump",
  Space: "jump",
  KeyJ: "attack",
  KeyZ: "attack",
  KeyK: "special",
  KeyX: "special",
};

const PREVENT_DEFAULT = new Set([...Object.keys(KEY_BINDINGS), "Enter"]);

export class InputManager {
  constructor(shell) {
    this.keys = new Set();
    this.controls = new Set();
    this.restartPressed = false;

    window.addEventListener("keydown", (event) => {
      if (PREVENT_DEFAULT.has(event.code)) event.preventDefault();
      if (event.code === "Enter" && !event.repeat) this.restartPressed = true;
      this.keys.add(event.code);
    });

    window.addEventListener("keyup", (event) => {
      this.keys.delete(event.code);
    });

    window.addEventListener("blur", () => {
      this.keys.clear();
      this.controls.clear();
    });

    shell.querySelectorAll("[data-control]").forEach((button) => {
      const control = button.dataset.control;
      const release = (event) => {
        this.controls.delete(control);
        button.classList.remove("is-pressed");
        if (event && button.hasPointerCapture(event.pointerId)) {
          button.releasePointerCapture(event.pointerId);
        }
      };

      button.addEventListener("pointerdown", (event) => {
        event.preventDefault();
        this.controls.add(control);
        button.classList.add("is-pressed");
        button.setPointerCapture(event.pointerId);
      });
      button.addEventListener("pointerup", release);
      button.addEventListener("pointercancel", release);
      button.addEventListener("lostpointercapture", () => release());
    });
  }

  isDown(control) {
    if (this.controls.has(control)) return true;
    return [...this.keys].some((code) => KEY_BINDINGS[code] === control);
  }

  read() {
    return {
      left: this.isDown("left"),
      right: this.isDown("right"),
      jump: this.isDown("jump"),
      attack: this.isDown("attack"),
      special: this.isDown("special"),
    };
  }

  takeRestart() {
    const pressed = this.restartPressed;
    this.restartPressed = false;
    return pressed;
  }
}
