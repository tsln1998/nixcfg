_: {
  # LibrePods: AirPods control/status support for Linux (battery, ANC, ear detection).
  programs.librepods.enable = true;

  # Fake adapter identity so iOS/Apple devices treat this host as an Apple accessory.
  hardware.bluetooth.settings = {
    General = {
      DeviceID = "bluetooth:004C:0000:0000";
      # Needed for the BlueZ features LibrePods relies on (e.g. LE/battery reporting).
      Experimental = true;
    };
  };

  # Workaround: LibrePods needs a dummy AVRCP player from WirePlumber;
  # Without it, volume and playback controls on AirPods misbehave (off by default in WirePlumber).
  services.pipewire.wireplumber.extraConfig = {
    "bluez-avrcp" = {
      "monitor.bluez.properties" = {
        "bluez5.dummy-avrcp-player" = true;
      };
    };
  };
}
