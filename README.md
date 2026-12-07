# uriel-cache

Personal NixOS binary cache and flake providing CI-built CUDA (`sm_75`) packages for `llama.cpp` and `stable-diffusion.cpp`, hosted on Cachix (`https://kshg9.cachix.org`).
```nix
{
  nix.settings = {
    extra-substituters = [ "https://kshg9.cachix.org" ];
    extra-trusted-public-keys = [
      "kshg9.cachix.org-1:L0w+khDGq6np2BB6jCPtPF9esrqbT6nmkDD9nt7RiwM="
    ];
  };
}
```
