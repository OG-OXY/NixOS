{
  ...
}:
{
  flake.homeModules.easyeffects = { ... }:
  {
    services.easyeffects = {
      enable = true;
      extraPresets = {
        Output = builtins.fromJSON (builtins.readFile ./Output.json);
        Input = builtins.fromJSON (builtins.readFile ./Input.json);
      };
      preset = {
        output = "Output";
        input = "Input";
      };
      settings = {
        Audio = {
          activateMonitorChannelVolumes = true;
        };
        EffectsPipelines = {
          outputSinkBlocklist = "alsa_output.pci-0000_01_00.1.hdmi-stereo";
          useCubicVolumes = true;
        };
        NativePluginWindow = {
          showNativePluginUi = true;
        };
        Presets = {
          lastLoadedOutputPreset = "Output";
        };
        StreamInputs = {
          inputDevice = "alsa_input.usb-046d_C922_Pro_Stream_Webcam_A8F9827F-02.analog-stereo";
          plugins = "autotune#0,pitch#0,echo_canceller#0,rnnoise#0,autogain#0";
          useDefaultInputDevice = false;
          visiblePage = "pluginsPage";
          visiblePlugin = "rnnoise#0";
        };
        StreamOutputs = {
          mostUsedPresets = "Output";
          outputDevice = "bluez_output.21_35_F7_94_2E_26.1";
          plugins = "loudness#0,equalizer#0,bass_enhancer#0,level_meter#0,limiter#0,rnnoise#0,pitch#0,reverb#0,exciter#0,expander#0,maximizer#0";
          useDefaultOutputDevice = false;
          usedPresets = "Output:1";
          visiblePage = "pluginsPage";
          visiblePlugin = "equalizer#0";
        };
        Window = {
          englishLanguage = true;
          height = "1032";
          visiblePage = "inputPage";
          width = "946";
          xdgGlobalShortcuts = true;
          shutdownOnWindowClosing = false;
        };
        Graph = {
          colorTheme = "mixSeries";
        };
      };
    };
  };
}
