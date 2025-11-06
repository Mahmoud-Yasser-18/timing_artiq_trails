{
  inputs.extrapkg.url = "git+https://git.m-labs.hk/M-Labs/artiq-extrapkg.git?ref=release-8";
  outputs = { self, extrapkg }:
    let
      pkgs = extrapkg.pkgs;
      artiq = extrapkg.packages.x86_64-linux;
      
      # Create a custom Python environment with Qt support
      pythonWithQt = pkgs.python3.withPackages (ps: [
        artiq.artiq
        artiq.flake8-artiq
        ps.pandas
        ps.scipy
        ps.numpy
        # Use matplotlib with Qt support instead of the default one
        (ps.matplotlib.override { enableQt = true; })
        ps.h5py
        ps.lmdb
        ps.pyqt5
        ps.jupyterlab
      ]);
      
    in {
      packages.x86_64-linux.default = pkgs.buildEnv {
        name = "artiq-env";
        paths = [
          pythonWithQt
          # Qt runtime dependencies
          pkgs.qt5.qtbase
          pkgs.qt5.qttools
          pkgs.qt5.qtwayland
          pkgs.libsForQt5.qt5ct
          
          # Additional useful tools
          pkgs.git
          pkgs.vim
          pkgs.htop
          pkgs.openocd

        ];
      };
      
      devShells.x86_64-linux.default = pkgs.mkShell {
        packages = [ 
          self.packages.x86_64-linux.default 
        ];
        
        # Set environment variables for Qt applications
        shellHook = ''
          export PYTHONPATH=$(pwd):$PYTHONPATH
          echo "Hello from ARTIQ dev shell with Qt support"
          echo "Environment versions:"
          
          # Qt environment configuration
          export QT_QPA_PLATFORM_PLUGIN_PATH="${pkgs.qt5.qtbase.bin}/lib/qt-*/plugins/platforms"
          export QT_PLUGIN_PATH="${pkgs.qt5.qtbase}/lib/qt-*/plugins"
          export QML2_IMPORT_PATH="${pkgs.qt5.qtbase}/lib/qt-*/qml"
          
          # For proper theming
          export QT_QPA_PLATFORMTHEME="qt5ct"
          export QT_AUTO_SCREEN_SCALE_FACTOR=1
          
          # Wayland/X11 support (auto-detect)
          if [ -n "$WAYLAND_DISPLAY" ]; then
            export QT_QPA_PLATFORM="wayland"
          else
            export QT_QPA_PLATFORM="xcb"
          fi
          
          # Fix for some Qt applications
          export QT_STYLE_OVERRIDE=""
          
          python3 - <<'PY'
import sys
try:
  from importlib.metadata import version, PackageNotFoundError
except Exception:
  from importlib_metadata import version, PackageNotFoundError

def safe_version(name):
  try:
    return version(name)
  except PackageNotFoundError:
    return "not installed"
  except Exception as e:
    return f"unknown ({e.__class__.__name__})"

print(f"Python {sys.version.split()[0]}")
for pkg in ["artiq", "numpy", "scipy", "pandas", "matplotlib", "PyQt5"]:
  ver = safe_version(pkg)
  print(f"{pkg:15} {ver}")
  
# Test Qt availability
try:
  from PyQt5.QtCore import QT_VERSION_STR
  print(f"Qt version:    {QT_VERSION_STR}")
except ImportError as e:
  print(f"Qt/PyQt5 test: Failed - {e}")
PY
          
          echo ""
          echo "Qt environment configured for PyQt5 applications"
          echo "You can now run your PyQt5 LMDB editor"
        '';
      };
    };
  
  nixConfig = {
    extra-trusted-public-keys = "nixbld.m-labs.hk-1:5aSRVA5b320xbNvu30tqxVPXpld73bhtOeH6uAjRyHc=";
    extra-substituters = "https://nixbld.m-labs.hk";
  };
}