# PipeWire audio server with PulseAudio compatibility and Framework 13 speaker DSP
{ ... }:

{
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  # PipeWire/WirePlumber DSP filter chain tuned for Framework 13 speakers
  # (requires nixos-hardware framework-13-7040-amd module)
  hardware.framework.laptop13.audioEnhancement.enable = true;
}
