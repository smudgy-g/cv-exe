import { expect, it, vi } from 'vitest';

vi.mock('#lib/server/auth.js', () => ({ auth: {} }));
const { actions } = await import('./+page.server');

it('only exposes the sign-in action', () => {
	expect(Object.keys(actions)).toEqual(['signIn']);
});
