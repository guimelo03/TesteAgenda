document.addEventListener("turbo:load", () => {
  console.log("agenda_form carregou na página");

  const remoteCheckbox = document.getElementById("remote_checkbox");
  const addressFields = document.getElementById("address_fields");

  const cepInput = document.getElementById("agenda_cep");
  const addressInput = document.getElementById("agenda_address");

  if (!remoteCheckbox || !addressFields) return;

  const meetingLinkField = document.getElementById("meeting_link_field");

  function toggleAddress() {
    const isRemote = remoteCheckbox.checked;

    addressFields.style.display = isRemote ? "none" : "block";
    
    if (meetingLinkField) {
      meetingLinkField.style.display = isRemote ? "block": "none";
    }
  }

  async function fetchAddressByCep(cepRaw) {
    const cep = String(cepRaw || "").trim().replace(/\D/g, "");

    if (!/^\d{8}$/.test(cep)) return;

    try {
      const url = `http://viacep.com.br/ws/${cep}/json/`;

      const resp = await fetch(url);

      if (!resp.ok) return;

      const data = await resp.json();

      if (data.erro) return;

      const parts = [
        data.logradouro,
        data.bairro,
        data.localidade,
        data.uf,
      ].filter(Boolean);

      if (addressInput && parts.length > 0) {
        addressInput.value = parts.join(" - ");
      }
    } catch (e) {

    }
  }

  remoteCheckbox.addEventListener("change", toggleAddress);
  toggleAddress();

  if (cepInput) {
    cepInput.addEventListener("blur", () => {
      if (remoteCheckbox.checked) return;
      fetchAddressByCep(cepInput.value);
    });
  }
});