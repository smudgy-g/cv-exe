import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import { dismissToast, showToast, toast } from './toast.svelte';

describe('toast', () => {
	beforeEach(() => vi.useFakeTimers());
	afterEach(() => {
		dismissToast();
		vi.useRealTimers();
	});

	it('shows a message', () => {
		showToast('x');
		expect(toast.message).toBe('x');
	});

	it('requests a fresh announcement for repeated messages', () => {
		showToast('x');
		const sequence = toast.sequence;
		showToast('x');
		expect(toast.message).toBe('x');
		expect(toast.sequence).toBe(sequence + 1);
	});

	it('dismisses the message', () => {
		showToast('x');
		dismissToast();
		expect(toast.message).toBe('');
	});

	it('dismisses the message after the timeout', () => {
		showToast('x', 1000);
		vi.advanceTimersByTime(999);
		expect(toast.message).toBe('x');
		vi.advanceTimersByTime(1);
		expect(toast.message).toBe('');
	});

	it('restarts the timer when a new message is shown', () => {
		showToast('a', 1000);
		vi.advanceTimersByTime(800);
		showToast('b', 1000);
		vi.advanceTimersByTime(800);
		expect(toast.message).toBe('b');
		vi.advanceTimersByTime(200);
		expect(toast.message).toBe('');
	});
});
