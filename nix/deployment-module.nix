{ lib, ... }:
{
  options.deployment = {
    targetHost = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      description = "SSH / ssh-ng:// destination host or IP for `jix fleet` (defaults to the flake host attribute name).";
    };
    targetUser = lib.mkOption {
      type = lib.types.str;
      default = "root";
      description = "SSH user for `jix fleet` connections.";
    };
    targetPort = lib.mkOption {
      type = lib.types.nullOr lib.types.port;
      default = null;
      description = "Optional SSH port for `jix fleet` connections.";
    };
    buildOnTarget = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Build remotely on the target host via `ssh-ng://` instead of building locally and pushing.";
    };
    tags = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "Tags used for `jix fleet --on @tag` filtering.";
    };
    allowLocalDeployment = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Allow deploying directly when running on this host.";
    };
    replaceUnknownProfiles = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Colmena-compatible profile replacement flag.";
    };
    privilegeEscalationCommand = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ "sudo" "-H" "--" ];
      description = ''Privilege escalation command used for remote activation when `targetUser != "root"`.'';
    };
    keys = lib.mkOption {
      type = lib.types.attrsOf lib.types.anything;
      default = { };
      description = "Colmena-compatible deployment keys map.";
    };
  };
}
