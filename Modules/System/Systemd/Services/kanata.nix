{
  ...
}:
{
  flake.nixosModules.kanata = { ... }:
  {
    services.kanata = {
      enable = true;
      keyboards.v3 = {
        devices = [ "/dev/input/by-id/usb-Keychron_Keychron_V3-event-kbd" ];
        config = ''
          (defsrc
            rctl u i o j k l m comm dot f g r t)

          (defalias
            num (layer-toggle numpad))

          (defchordsv2
            (f g) S-4 30 all-released ()
            (r t) S-5 30 all-released ())

          (deflayer base
            @num u i o j k l m comm dot f g r t)

          (deflayer numpad
            _    7 8 9 4 5 6 1 2    3   _ _ _ _)
        '';
      };
    };    
  };
}
