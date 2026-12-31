// The splash screen of the graphical menu
#include "menu_gfx.h"
#if FRENS_GFX_MENU
#include "splash_picture.h"
#include "repo_code.h"

void splashPage(MenuGfx::Splash &page)
{
    static const MenuGfx::Credit credits[] = {
        {"Based on", "MAME, Paul Leaman"},
        {"Z80", "J. Buchmueller, A. Holub"},
        {"YM2203", "J. Burczynski, T. Satoh"},
        {nullptr, "Eke-Eke, Aaron Giles"},
        {"Pico port", "@frenskefrens"},
#if HSTX
        {"HDMI driver", "fliperama86"},
#else
        {"DVI driver", "@shuichi_takano"},
#endif
        {"NES/WII controllers", "@PaintYourDragon"},
        {nullptr, "@adafruit"},
    };
    page.picture = &splashPicture;
    page.clip = &splashPictureClip;
    page.title = "Pico-1943";
    page.subtitle = "1943 and 1943 Kai";
    page.credits = credits;
    page.creditCount = sizeof(credits) / sizeof(credits[0]);
    page.link = "github.com/PicoPlus-devel/pico-1943";
    page.repo = &repoCode;
}
#endif
