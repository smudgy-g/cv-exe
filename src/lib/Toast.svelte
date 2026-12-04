<script lang="ts">
	import { t } from '#lib/i18n.svelte.js';
	import { dismissToast, toast } from '#lib/toast.svelte.js';
</script>

<div class="sr-only" role="alert" aria-atomic="true">
	{#key toast.sequence}{#if toast.message}<span>{toast.message}</span>{/if}{/key}
</div>

<div class="toast" class:open={toast.message}>
	{#if toast.message}
		<p aria-hidden="true">{toast.message}</p>
		<button type="button" aria-label={t('toast.close')} onclick={dismissToast}>✕</button>
	{/if}
</div>

<style>
	.toast {
		display: none;
		position: fixed;
		bottom: 16px;
		right: 16px;
		z-index: 10;
		max-width: min(420px, calc(100vw - 32px));
		max-height: calc(100vh - 32px);
		background: var(--badbg);
		color: var(--bad);
		border: 1px solid var(--ink);
		box-shadow: var(--shadow);
		font-family: var(--mono);
		align-items: stretch;
		gap: 16px;
		padding: 12px 16px;
	}

	.toast.open {
		display: flex;
	}

	@media print {
		.toast.open {
			display: none;
		}
	}

	p {
		min-width: 0;
		margin: 0;
		overflow: auto;
		overflow-wrap: anywhere;
	}

	button {
		align-self: center;
		flex: none;
		background: none;
		border: 0;
		color: inherit;
		cursor: pointer;
		font: inherit;
	}
</style>
