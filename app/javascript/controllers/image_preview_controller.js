import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "preview"]

  preview() {
    const files = this.inputTarget.files
    this.previewTarget.innerHTML = ""
    Array.from(files).forEach(file => {
      const reader = new FileReader()
      reader.onload = e => {
        const img = document.createElement("img")
        img.src = e.target.result
        img.className = "inline-block mr-2 rounded h-16 w-16 object-cover"
        this.previewTarget.appendChild(img)
      }
      reader.readAsDataURL(file)
    })
  }
}
