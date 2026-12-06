{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config = {
          allowUnfree = true;
          cudaSupport = true;
        };
      };
      lib = pkgs.lib;

      dropPrefixes = [
        "-DCMAKE_CUDA_ARCHITECTURES"
        "-DGGML_CUDA_FORCE_MMQ"
        "-DGGML_CUDA_FA_ALL_QUANTS"
        "-DGGML_CPU_ALL_VARIANTS"
        "-DLLAMA_BUILD_TESTS"
      ];

      optimizeFor1650 =
        pkg:
        pkg.overrideAttrs (old: {
          doCheck = false;
          cmakeFlags =
            (builtins.filter (f: !(lib.any (p: lib.hasPrefix p f) dropPrefixes)) (old.cmakeFlags or [ ]))
            ++ [
              "-DCMAKE_CUDA_ARCHITECTURES=75"
              "-DGGML_CUDA_FORCE_MMQ=ON"
              "-DGGML_CUDA_FA_ALL_QUANTS=OFF"
              "-DGGML_CPU_ALL_VARIANTS=OFF"
              "-DGGML_AVX2=ON"
              "-DGGML_FMA=ON"
              "-DGGML_F16C=ON"
              "-DGGML_BMI2=ON"
              "-DLLAMA_BUILD_TESTS=OFF"
            ];
        });
    in
    {
      packages.${system} = {
        llama-cpp = optimizeFor1650 pkgs.llama-cpp-cuda;
        stable-diffusion-cpp = optimizeFor1650 pkgs.stable-diffusion-cpp-cuda;
      };
    };
}
