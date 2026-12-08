(async () => {
  const tabs = await browser.tabs.query({active: true, currentWindow: true});
  const tab = tabs[0];
  const host = tab?.url ? normalizeHost(tab.url) : null;
  document.getElementById('url').textContent = host || 'No supported website selected';
  document.getElementById('block').disabled = !host;
  document.getElementById('block').onclick = async () => {
    try {
      await addBlocked(tab.url);
      document.getElementById('status').textContent = 'Blocked: ' + host;
      // Background storage listener closes matching tabs, including this one.
    } catch (e) { document.getElementById('status').textContent = e.message; }
  };
  document.getElementById('settings').onclick = () => browser.runtime.openOptionsPage();
})();
