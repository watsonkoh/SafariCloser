const list = document.getElementById('list');
const status = document.getElementById('status');
async function render() {
  list.replaceChildren();
  for (const host of (await getBlocked()).sort()) {
    const li = document.createElement('li');
    const label = document.createElement('span'); label.textContent = host;
    const button = document.createElement('button');
    button.textContent = 'Delete'; button.className = 'danger';
    button.onclick = async () => {
      await browser.storage.local.set({blocked: (await getBlocked()).filter(x => x !== host)});
      status.textContent = 'Removed ' + host;
      await render();
    };
    li.append(label, button); list.append(li);
  }
}
(async () => {
  const {enabled = true} = await browser.storage.local.get('enabled');
  document.getElementById('enabled').checked = enabled;
  document.getElementById('enabled').onchange = e => browser.storage.local.set({enabled: e.target.checked});
  document.getElementById('addForm').onsubmit = async e => {
    e.preventDefault();
    try {
      const host = await addBlocked(document.getElementById('domain').value.trim());
      status.textContent = 'Added ' + host;
      document.getElementById('domain').value = '';
      await render();
    } catch (error) { status.textContent = error.message; }
  };
  await render();
})();
