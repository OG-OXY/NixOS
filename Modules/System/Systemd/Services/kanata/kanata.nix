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
            pause rctl u i o j k l m , . q w e r t a s d f g z x c v b)

          (defalias
            num   (layer-toggle numpad)
            g-on  (layer-switch gaming)
            g-off (layer-switch base))

          (defchordsv2
            (f g) S-3 45 all-released (gaming)
            (r t) S-4 45 all-released (gaming)
            (r g) S-5 45 all-released (gaming)
            (v b) S-6 45 all-released (gaming)
            (s e) S-7 45 all-released (gaming)
            (w d) S-8 45 all-released (gaming)
            (w e) S-9 45 all-released (gaming)
            (e r) - 45 all-released (gaming)
            (e f) = 45 all-released (gaming)
            (s d) [ 45 all-released (gaming)
            (d f) S-[ 45 all-released (gaming)
            (x c) \ 45 all-released (gaming)
            (a s) S-, 45 all-released (gaming)
            (z x) S-. 45 all-released (gaming)
            (a w) S-; 45 all-released (gaming)
            (c v) S-\ 45 all-released (gaming))

          (deflayer base
            @g-on @num u i o j k l m , . q w e r t a s d f g z x c v b)

          (deflayer numpad
            _     _    _ _ _ _ _ _ _ _ _ _ 7 8 9 _ _ 4 5 6 _ _ 1 2 3 _)

          (deflayer gaming
            @g-off _   _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _)
        '';
      };
    };    
  };
}
          # config = ''
        #   (defsrc
        #     rctl u i o j k l m , . q w e r t a s d f g z x c v b)

        #   (defalias
        #     num (layer-toggle numpad))

        #   (defchordsv2
        #     (f g) S-3 45 all-released ()
        #     (r t) S-4 45 all-released ()
        #     (r g) S-5 45 all-released ()
        #     (v b) S-6 45 all-released ()
        #     (s e) S-7 45 all-released ()
        #     (w d) S-8 45 all-released ()
        #     (w e) S-9 45 all-released ()
        #     (e r) - 45 all-released ()
        #     (e f) = 45 all-released ()
        #     (s d) [ 45 all-released ()
        #     (d f) S-[ 45 all-released ()
        #     (x c) \ 45 all-released ()
        #     (a s) S-, 45 all-released ()
        #     (z x) S-. 45 all-released ()
        #     (a w) S-; 45 all-released ()
        #     (c v) S-\ 45 all-released ())

        #   (deflayer base
        #     @num u i o j k l m , . q w e r t a s d f g z x c v b)

        #   (deflayer numpad
        #     _    _ _ _ _ _ _ _ _ _ _ 7 8 9 _ _ 4 5 6 _ _ 1 2 3 _)
        # '';
