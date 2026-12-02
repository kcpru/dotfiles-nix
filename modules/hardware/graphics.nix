# GPU acceleration (OpenGL/Vulkan 64-bit & 32-bit + ROCm OpenCL for Radeon 760M)
{ pkgs, ... }:

{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      # OpenCL acceleration (e.g. Darktable, FreeCAD, GPU compute)
      rocmPackages.clr.icd
    ];
  };
}
