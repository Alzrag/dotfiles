if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Show system info at terminal launch
if status is-interactive
    fastfetch
end

# Pyenv setup for fish
set -Ux PYENV_ROOT $HOME/.pyenv
set -Ux PATH $PYENV_ROOT/bin $PATH

set -gx QUARTUS_ROOTDIR /home/alzrag/intel_FPGA/quartus/quartus
fish_add_path $QUARTUS_ROOTDIR/bin /home/alzrag/intel_FPGA/quartus/questa_fse/bin
set -gx QT_QPA_PLATFORM xcb
