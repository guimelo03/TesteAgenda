document.addEventListener("turbo:load", () => {

  const remoteCheckbox = document.getElementById("remote_checkbox");
  const addressFields = document.getElementById("address_fields");

  if (!remoteCheckbox || !addressFields) return;

  function toggleAddress() {
    addressFields.style.display = remoteCheckbox.checked ? "none" : "block";
  }

  remoteCheckbox.addEventListener("change", toggleAddress);
  toggleAddress();
});
