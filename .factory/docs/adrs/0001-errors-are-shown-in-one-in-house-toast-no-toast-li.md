# 0001: Errors are shown in one in-house toast, no toast library

- **Status:** accepted
- **Date:** 2026-12-04
- **Revisit if:** we need features a few lines of Svelte can't cover well, such as stacked or queued notifications, actions inside toasts, or several toast types, so that a library would cost less than maintaining our own.

## Context

Errors from saving the profile, generating an application and regenerating it appeared as small status lines next to the button. People who had scrolled away, or were watching the loading overlay, missed them. These errors now need to show in a fixed corner of the screen, be announced to screen readers, be dismissible and hide on their own. Doing that takes a small piece of state, a timer and one component.

## Decision

We will not add a toast or notification library. User-facing errors go through our own single toast (src/lib/toast.svelte.ts with src/lib/Toast.svelte, mounted once in the root layout), and every new error uses it.

## Consequences

No new dependency, and the toast follows the app's own styles and translations. Only one message shows at a time; a new one replaces the old. Anything richer (queues, toast types, action buttons) has to be built by us. Older inline error lines that remain are exceptions to move over when someone touches them.
