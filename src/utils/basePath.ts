/**
 * Returns the base path when running behind Home Assistant Ingress
 * (e.g. "/api/hassio_ingress/<token>"), or "" for direct access.
 */
export function getBasePath(): string {
  if (typeof window === 'undefined') return '';
  const match = window.location.pathname.match(/^(\/api\/hassio_ingress\/[^/]+)/);
  return match ? match[1] : '';
}
