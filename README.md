# Kartklar / Slint

Separat forsøk: C++20-logikk, et lite Slint-GUI og standard Material-widgets.
Ingen server, ingen JavaScript og ingen endringer i imshell-prosjektet.

```sh
just bootstrap
just mobile
just test
just ide
```

`just` viser kommandoene. `just check` tester også oppstart og C++/GUI-callback.
`just diagnostics` viser faktiske kompilatorfeil for en ukjent egenskap og feil type.
CMake-presetet `linux-debug` deles mellom terminalen og Qt Creator; GDB debugger
C++-callbacken i `src/main.cpp`. GUI-et ligger i `ui/app.slint`.

Offisiell Slint 1.19.1 Linux x86-64 SDK med fast SHA-256 hentes separat ved bootstrap.
Lokale bygg krever ikke Rust. Ingen nettverksnedlasting skjer under bygg.
Forutsetter GCC, CMake, Ninja, GoogleTest, curl, tar, sha256sum, rg og just.

Tekstvisning bruker skrivebeskyttede `TextInput`-kontroller med markering;
kopierknappene bruker Slints standard kopifunksjon. Markering med fingre på iPhone
og iOS-bygg er ikke testet. Dette forsøket lover ikke UIKit-utseende.

Egen kode: MIT. Slint brukes under Royalty-free License 2.0, med `AboutSlint`
i Om-siden. Slint har andre vilkår enn prosjektets kode:
https://www.slint.dev/terms-and-conditions#slint-royalty-free-license-20

Offentlig repo: https://github.com/knutpett/kartklar-slint
Ingen betalte tjenester eller Apple-tilganger er opprettet.
