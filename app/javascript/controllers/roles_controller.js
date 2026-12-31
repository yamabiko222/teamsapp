import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "list", "template", "item" ]

  add() {
    const html = this.templateTarget.innerHTML.replaceAll("NEW_ROLE", Date.now())
    this.listTarget.insertAdjacentHTML("beforeend", html)
  }

  remove(event) {
    event.target.closest("[data-roles-target='item']").remove()
  }
}