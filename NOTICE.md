# Notice

## Minecraft

Not an official Minecraft product. Not approved by or associated with Mojang or Microsoft.

"Minecraft" is a trademark of Mojang Synergies AB. RedstoneBench uses the unmodified Minecraft Java Edition 1.21.5 dedicated server only as a test environment.

- The server jar (`server.jar`) is downloaded from Mojang at install time by `rsbench setup`, from the address in Mojang's official version manifest. Its SHA-1 is checked against the manifest (the value is recorded in [VERSIONS.md](VERSIONS.md)). It is stored under `server/`, which is gitignored. The project does not redistribute the jar in this repository or in release copies.
- No Mojang assets (textures, sounds, models, game files) are shipped. Task prompts use block names such as `minecraft:repeater` only as identifiers.
- You must accept the Minecraft EULA (https://www.minecraft.net/en-us/eula) yourself. `scripts\setup.ps1 -AcceptEula` and `rsbench setup --accept-eula` record that you have done so. Nothing in this project accepts it for you.
- A licensed Minecraft account is needed only if you join the test server with the game client.

## Java runtime

The Java 21 runtime is downloaded at install time from Eclipse Adoptium (Eclipse Temurin build) into `.tools/jre-21/`, which is gitignored, and verified by hash. The build that was used is recorded in [VERSIONS.md](VERSIONS.md). Its own notice file, `.tools/jre-21/NOTICE`, declares the licence GPL-2.0 with the Classpath Exception. It is not part of this repository or of release copies.

## Model providers

Prompts are sent only to the providers you configure in `config/models.yaml`, with the keys you put in `.env`. You are responsible for following each provider's terms of use. Provider names (EVREN and others) belong to their owners and appear in the project only to identify the service that was called.

## Third-party Python packages

The direct dependencies of `pyproject.toml`, with the version installed in `.venv` and the licence as reported by `pip show` (checked on 30 November 2026). Python 3.11 or newer is required; the environment used for this project runs CPython 3.14.0.

| Package | Used for | Version | Licence reported by pip |
|---|---|---|---|
| click | command line | 8.5.1 | BSD-3-Clause |
| PyYAML | model list and config files | 6.0.4 | MIT |
| jsonschema | submission schemas | 4.26.0 | MIT |
| numpy | statistics | 2.5.5 | BSD-3-Clause AND 0BSD AND MIT AND Zlib AND CC0-1.0 |
| matplotlib | report figures | 3.11.2 | "License agreement for matplotlib versions 1.3.0 and later" (the Matplotlib licence) |
| httpx | model API requests | 0.29.0 | BSD-3-Clause |
| fastapi | local web interface | 0.165.0 | MIT |
| uvicorn | local web server | 0.55.0 | BSD-3-Clause |

Optional dependencies (extras in `pyproject.toml`):

| Package | Extra | Version | Licence reported by pip |
|---|---|---|---|
| pytest | `dev` (installed by `scripts\setup.ps1`) | 9.2.0 | MIT |
| Pillow | `render` (installed in this environment; not required by the current code paths) | 13.0.0 | MIT-CMU |
| google-genai | `google` | not installed here, not checked | not checked |

`fastapi` also installs further packages (for example pydantic 2.14.4, MIT). Their licences are those of their own distributions; run `.venv\Scripts\python.exe -m pip show NAME` for any of them.

## Sources

The works the project relies on are listed in `report/references.bib` and cited by BibTeX key in the documents.
