# Framework 13 Goodix MOC (27c6:609c) fingerprint reader
# Uses upstream fprintd/libfprint (goodixmoc driver).
# Do NOT enable services.fprintd.tod with libfprint-2-tod1-goodix — that driver
# targets older Dell 53xc sensors and downgrades fprintd to 1.90.x.
{ lib, pkgs, ... }:

let
  fprintReset = pkgs.writeShellApplication {
    name = "fprint-reset";
    runtimeInputs = [
      pkgs.coreutils
      pkgs.systemd
      (pkgs.python3.withPackages (p: [ p.pygobject3 ]))
    ];
    text = ''
      if [ "$(id -u)" -ne 0 ]; then
        echo "Run as root: sudo fprint-reset" >&2
        exit 1
      fi

      export GI_TYPELIB_PATH="${
        lib.makeSearchPath "lib/girepository-1.0" [
          pkgs.libfprint
          pkgs.gusb.out
          pkgs.json-glib.out
          pkgs.glib.out
          pkgs.gobject-introspection
        ]
      }''${GI_TYPELIB_PATH:+:$GI_TYPELIB_PATH}"

      echo "Stopping fprintd..."
      systemctl stop fprintd.service || true

      python3 - <<'EOF'
      import gi
      gi.require_version("FPrint", "2.0")
      from gi.repository import FPrint

      ctx = FPrint.Context()
      ctx.enumerate()
      devices = ctx.get_devices()
      if not devices:
          raise SystemExit("No fingerprint devices found.")

      for dev in devices:
          print(f"Clearing storage on: {dev.get_name()} (driver: {dev.get_driver()})")
          dev.open_sync()
          try:
              if dev.has_feature(FPrint.DeviceFeature.STORAGE_CLEAR):
                  dev.clear_storage_sync()
                  print("Onboard storage cleared.")
              else:
                  prints = dev.list_prints_sync()
                  for pr in prints:
                      dev.delete_print_sync(pr)
                  print(f"Deleted {len(prints)} stored print(s).")
          finally:
              dev.close_sync()
      EOF

      echo "Starting fprintd..."
      systemctl start fprintd.service
      echo "Done! Now enroll your finger with: fprintd-enroll"
    '';
  };
in
{
  services.fprintd.enable = true;

  # Helper command (`sudo fprint-reset`) to wipe stale Windows Hello / dual-boot templates
  environment.systemPackages = [ fprintReset ];
}
