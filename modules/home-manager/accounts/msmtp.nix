{
  flake.modules.homeManager.email =
    { config, ... }:
    let
      accountNames = [
        "work"
        "migadu"
      ];
      msmtpLogFiles = map (name: "f ${config.xdg.cacheHome}/.msmtp_${name}.log 0644 - - -") accountNames;
      mkMsmtp = name: {
        enable = true;
        # Setting the log is imperative to be able to send email...
        extraConfig = {
          logfile = "${config.xdg.cacheHome}/.msmtp_${name}.log";
        };
      };
    in
    {
      # Create files for cache
      systemd.user.tmpfiles.rules = msmtpLogFiles;

      # Enable msmtp for accounts
      accounts = {
        email = {
          accounts = {
            migadu = {
              msmtp = mkMsmtp "migadu";
            };
            work = {
              msmtp = mkMsmtp "work";
            };
          };
        };
      };
      programs = {
        msmtp = {
          enable = true;
        };
      };
    };
}
