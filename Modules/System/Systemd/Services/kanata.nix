{
  ...
}:
{
  flake.nixosModules.kanata = { ... }:
  {
    services.kanata = {
      enable = true;
      keyboards.v3_8k = {
        devices = [ "/dev/input/by-id/usb-Keychron_Keychron_V3_8K_C175A90000C0A6210687911300000000-event-kbd" ];
        extraDefCfg = "concurrent-tap-hold yes";
        config = ''
          (defsrc
            rctl u i o j k l m , . f g r t e d s w x c v)

          (defalias
            num (layer-toggle numpad))

          (defchordsv2
            (f g) = 30 all-released ()
            (r t) - 30 all-released ()
            (e r) S-9 30 all-released ()
            (d f) S-[ 30 all-released ()
            (w e) [ 30 all-released ()
            (s d) S-, 30 all-released ()
            (x c) S-. 30 all-released ()
            (c v) S-\ 30 all-released ()
            (v g) \ 30 all-released ()
            (t g) S-8 30 all-released ()
            (e d) S-7 30 all-released ()
            (w s) S-6 30 all-released ())

          (deflayer base
            @num u i o j k l m , . f g r t e d s w x c v)

          (deflayer numpad
            _    7 8 9 4 5 6 1 2    3   _ _ _ _ _ _ _ _ _ _ _)
        '';
        # config = ''
        #   (defsrc
        #     rctl u i o j k l m , . f g r t)

        #   (defalias
        #     num (layer-toggle numpad))

        #   (defchordsv2
        #     (f g) S-4 30 all-released ()
        #     (r t) S-5 30 all-released ())

        #   (deflayer base
        #     @num u i o j k l m , . f g r t)

        #   (deflayer numpad
        #     _    7 8 9 4 5 6 1 2    3   _ _ _ _)
        # '';
      };
    };    
  };
}
