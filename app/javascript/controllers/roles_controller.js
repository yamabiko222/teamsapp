import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "list", "template", "item" ]

  add() {
    const html = this.templateTarget.innerHTML.replaceAll("NEW_ROLE", Date.now())
    this.listTarget.insertAdjacentHTML("beforeend", html)
  }

    remove(event) {
    const item = event.target.closest("[data-roles-target='item']")
    const destroyField = item.querySelector("input[name$='[_destroy]']")

    if (destroyField) {
      destroyField.value = "1"
      item.hidden = true
    } else {
      item.remove()
    }
  }
}