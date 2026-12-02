# PipeWire audio server with PulseAudio compatibility
{ ... }:

{
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };
}
