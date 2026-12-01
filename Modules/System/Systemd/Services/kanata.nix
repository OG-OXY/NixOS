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
            rctl u i o j k l m , . q w e r t a s d f g z x c v b)

          (defalias
            num (layer-toggle numpad))

          (defchordsv2
            (f g) S-3 45 all-released ()
            (r t) S-4 45 all-released ()
            (r g) S-5 45 all-released ()
            (v b) S-6 45 all-released ()
            (s e) S-7 45 all-released ()
            (w d) S-8 45 all-released ()
            (w e) S-9 45 all-released ()
            (e r) - 45 all-released ()
            (e f) = 45 all-released ()
            (s d) [ 45 all-released ()
            (d f) S-[ 45 all-released ()
            (x c) \ 45 all-released ()
            (a s) S-, 45 all-released ()
            (z x) S-. 45 all-released ()
            (a w) S-; 45 all-released ()
            (c v) S-\ 45 all-released ())

          (deflayer base
            @num u i o j k l m , . q w e r t a s d f g z x c v b)

          (deflayer numpad
            _    _ _ _ _ _ _ _ _ _ _ 7 8 9 _ _ 4 5 6 _ _ 1 2 3 _)
        '';
      };
    };    
  };
}
# (z x)  
# (a w)
# (e f)
# (r g) 30 all-released ())
# config = ''
#   (defsrc
#     rctl u i o j k l m , . f g r t e d s w x c v)

#   (defalias
#     num (layer-toggle numpad))

#   (defchordsv2
#     (f g) = 30 all-released ()
#     (r g) S-5 30 all-released ()
#     (r t) - 30 all-released ()
#     (f t) S-4 30 all-released ()
#     (e r) S-9 30 all-released ()
#     (e f) S-3 30 all-released ()
#     (d f) S-[ 30 all-released ()
#     (d r)  30 all-released ()
#     (s d) [ 30 all-released ()
#     (w e) S-, 30 all-released ()
#     (x c) S-. 3 all-released ()
#     (c v) S-\ 30 all-released ()
#     (v g) \ 30 all-released ()
#     (a w) S-8 30 all-released ()
#     (s e) S-7 30 all-released ()
#     (w d) S-6 30 all-released ())
     
  #   (deflayer base
#     @num u i o j k l m , . f g r t e d s w x c v)

#   (deflayer numpad
#     _    7 8 9 4 5 6 1 2    3   _ _ _ _ _ _ _ _ _ _ _)
# '';
# (f t) S-4 30 all-released ()
