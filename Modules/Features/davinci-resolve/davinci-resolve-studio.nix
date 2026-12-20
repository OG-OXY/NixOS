
{
  ...
}:
{
  flake.nixosModules.davinci-resolve-studio = { pkgs, ... }:
  let
    patchedStdenv = pkgs.stdenv // {
      mkDerivation = args:
        let
          isResolve =
            builtins.isAttrs args
            && (args.pname or "") == "davinci-resolve-studio";
          patchedArgs =
            if isResolve then
              args // {
                nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [
                  pkgs.perl
                  pkgs.patchelf
                ];
                postInstall = (args.postInstall or "") + ''
                  perl -pi -e 's/\x03\x00\x89\x45\xFC\x83\x7D\xFC\x00\x74\x11\x48\x8B\x45\xC8\x8B/\x03\x00\x89\x45\xFC\x83\x7D\xFC\x00\xEB\x11\x48\x8B\x45\xC8\x8B/g' $out/bin/resolve

                  perl -pi -e 's/\x74\x11\x48\x8B\x45\xC8\x8B\x55\xFC\x89\x50\x58\xB8\x00\x00\x00/\xEB\x11\x48\x8B\x45\xC8\x8B\x55\xFC\x89\x50\x58\xB8\x00\x00\x00/g' $out/bin/resolve

                  perl -0777 -pi -e 's/\x74(.\xBF\x16\x00\x00\x00\xBE.\x01\x00\x00\xE8..\x05)/\x75$1/g' $out/bin/resolve

                  mkdir -p $out/.license

                  cat <<'EOF' > $out/.license/blackmagic.lic
                    LICENSE blackmagic davinciresolvestudio 999999 permanent uncounted
                    hostid=ANY issuer=CGP customer=CGP issued=28-dec-2023
                    akey=0000-0000-0000-0000 _ck=00 sig="00"
                    EOF
                  test -s $out/.license/blackmagic.lic
                '';
              }
            else
              args;
        in
        pkgs.stdenv.mkDerivation patchedArgs;
    };

    Davinci = pkgs.davinci-resolve-studio.override {
      stdenv = patchedStdenv;
    };
  in
  {
    environment.systemPackages = [
      Davinci
    ];
  };
}
