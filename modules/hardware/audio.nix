# PipeWire audio server with PulseAudio and 32-bit ALSA compatibility (for Steam/Proton)
{ ... }:

{
  services.pipewire = {
    enable = true;
    alsa = {
      enable = true;
      support32Bit = true;
    };
    pulse.enable = true;
  };

  # Disabled: nixos-hardware's WirePlumber DSP filter hides the raw speaker sink
  # and fails to link on PipeWire 1.6.x, leaving zero audio output sinks.
  hardware.framework.laptop13.audioEnhancement.enable = false;
}
