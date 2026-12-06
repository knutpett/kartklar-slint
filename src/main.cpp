#include "app.h"
#include "coordinates.hpp"
#include <chrono>
#include <cstdio>
#include <string_view>

void updateResults(const slint::ComponentHandle<AppWindow>& window, std::string_view input) {
    const auto position = parseCoordinates(input);
    if (!position) {
        window->set_error("Ugyldig posisjon. Bruk desimalgrader med N/S og Ø/E/W, eller fortegn og desimalpunktum.");
        window->set_decimal("");
        window->set_minutes("");
        window->set_seconds("");
        return;
    }
    window->set_error("");
    window->set_decimal(slint::SharedString(decimalDegrees(*position)));
    window->set_minutes(slint::SharedString(degreesMinutes(*position)));
    window->set_seconds(slint::SharedString(degreesMinutesSeconds(*position)));
}

int main(int argc, char** argv) {
    bool mobile = false;
    bool smoke = false;
    for (int i = 1; i < argc; ++i) {
        const std::string_view argument(argv[i]);
        if (argument == "--mobile") mobile = true;
        else if (argument == "--smoke") smoke = true;
        else { std::fputs("Usage: kartklar_slint [--mobile] [--smoke]\n", stderr); return 2; }
    }
    auto window = AppWindow::create();
    const slint::ComponentWeakHandle<AppWindow> weak(window);
    window->on_convert([weak](const slint::SharedString& text) {
        if (auto window = weak.lock()) updateResults(*window, std::string_view(text));
    });
    window->invoke_convert(window->get_input());
    if (smoke && std::string_view(window->get_decimal()) != "59.54806, 9.81357") {
        std::fputs("Initial C++/Slint property update failed\n", stderr);
        return 1;
    }
    if (!mobile) window->window().set_size(slint::LogicalSize({900, 700}));
    slint::Timer timer;
    if (smoke)
        timer.start(slint::TimerMode::SingleShot, std::chrono::milliseconds(500), [] { slint::quit_event_loop(); });
    window->run();
    if (smoke) std::puts("Slint startup and C++ callback check passed");
}
