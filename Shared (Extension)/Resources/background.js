importScripts('common.js');
async function checkTab(tabId, url) {
  if (!url || !/^https?:\/\//i.test(url)) return;
  const {enabled = true} = await browser.storage.local.get('enabled');
  if (!enabled) return;
  if (isBlocked(url, await getBlocked())) {
    try { await browser.tabs.remove(tabId); } catch (e) { console.warn(e); }
  }
}
browser.tabs.onUpdated.addListener((id, info) => {
  if (info.url) checkTab(id, info.url);
});
browser.tabs.onCreated.addListener(tab => checkTab(tab.id, tab.url));
browser.storage.onChanged.addListener(async (changes, area) => {
  if (area !== 'local' || (!changes.blocked && !changes.enabled)) return;
  const tabs = await browser.tabs.query({});
  for (const tab of tabs) await checkTab(tab.id, tab.url);
});
