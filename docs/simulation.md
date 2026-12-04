# Why doesn't my simulation work?

For a Java robot project, a couple prerequisites must be met for the WPILib Simulation and GUI to launch:

## 1) Proper JDK

You must be using the correct JDK for your version of WPILib. WPILib uses different versions of the Temurin JDK.

You can get this by either installing the correct version of the Temurin JDK for your WPILib version (WPILib 2027 uses Temurin JDK 25), or extracting it from the WPILib installer, available on the WPILib downloads page.

Once you have the correct JDK, set `$JAVA_HOME` to it's location.

## 2) Simgui Enabled

- `$HALSIM_EXTENSIONS` must be set to a valid `libhalsim_gui.so`.
- One can be found in the `build/` folder of your repository.
- Alternatively add `wpi.sim.addGui().defaultEnabled = true` to your `build.gradle`

## 3) Env Setup

You can set up environment variables in a nix development shell, or by sourcing a script similar to the one below.

This script assumes that you are in the root of your project directory when being ran:

```sh
export HALSIM_EXTENSIONS="$PWD"/build/jni/release/libhalsim_gui.so # if not setting up build.gradle
export JAVA_HOME="$HOME"/wpilib/YYYY/jdk/
```

## 4) 🎉

Run the simulation with `./gradlew run`.

## 5) Troubleshooting

If you get `GLFW Error 65542: GLX: Failed to load GLX` when trying to open the simgui you may need to LibGL to nix-ld.

```nix
programs.nix-ld = {
  enable = true;
  libraries = with pkgs; [
    ...,
    libGL,
  ];
};
```

If you get `java: entrygroup.c:303: avahi_entry_group_is_empty: Assertion ``group' failed`, you must enable avahi with user publishing.

```nix
services.avahi.settings = {
  enable = true;
  publish = {
    disable-user-service-publishing = false;
    publish-addresses = true;
  };
};
```