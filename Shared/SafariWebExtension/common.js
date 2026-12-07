function normalizeHost(value) {
  try {
    const url = new URL(value.includes('://') ? value : 'https://' + value);
    if (!['http:', 'https:'].includes(url.protocol)) return null;
    return url.hostname.toLowerCase().replace(/\.$/, '');
  } catch { return null; }
}
async function getBlocked() {
  const data = await browser.storage.local.get('blocked');
  return Array.isArray(data.blocked) ? data.blocked : [];
}
async function addBlocked(value) {
  const host = normalizeHost(value);
  if (!host) throw new Error('Invalid website URL');
  const blocked = await getBlocked();
  if (!blocked.includes(host)) await browser.storage.local.set({blocked: [...blocked, host]});
  return host;
}
function isBlocked(url, blocked) {
  const host = normalizeHost(url);
  return !!host && blocked.some(domain => host === domain || host.endsWith('.' + domain));
}
