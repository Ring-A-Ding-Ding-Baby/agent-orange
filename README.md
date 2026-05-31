MEMO ON HOW TO USE

To build an image run:
```nix build .#nixosConfigurations.agent-orange.config.system.build.sdImage```

To rebuild configuration and deploy to remote host run
```nixos-rebuild switch --flake .#agent-orange --build-host localhost --target-host root@your-orange-pi```
