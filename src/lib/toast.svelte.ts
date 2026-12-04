// This shared state only changes in browser event handlers, never during server rendering.
export const toast = $state({ message: '', sequence: 0 });

let timer: ReturnType<typeof setTimeout> | undefined;

export function showToast(message: string, ms = 6000) {
	toast.message = message;
	toast.sequence++;
	clearTimeout(timer);
	timer = setTimeout(dismissToast, ms);
}

export function dismissToast() {
	clearTimeout(timer);
	timer = undefined;
	toast.message = '';
}
