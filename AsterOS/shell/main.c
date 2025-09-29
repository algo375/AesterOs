#include <wlr/backend.h>
#include <wlr/render/wlr_renderer.h>
#include <wlr/types/wlr_output.h>
#include <wlr/types/wlr_compositor.h>
#include <wlr/types/wlr_xdg_shell.h>
#include <wlr/util/log.h>

struct wl_display *display;

int main() {
    wlr_log_init(WLR_INFO, NULL);
    display = wl_display_create();
    struct wlr_backend *backend = wlr_backend_autocreate(display);
    struct wlr_renderer *renderer = wlr_backend_get_renderer(backend);

    if (!backend || !renderer) {
        wlr_log(WLR_ERROR, "Failed to init backend or renderer");
        return 1;
    }

    struct wlr_compositor *compositor = wlr_compositor_create(display, renderer);
    struct wlr_xdg_shell *xdg_shell = wlr_xdg_shell_create(display);

    wl_display_run(display);
    wl_display_destroy(display);
    return 0;
}
