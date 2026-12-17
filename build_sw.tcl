# Run with the Vitis 2023.1 XSCT, from the project directory:
# xsct build_sw.tcl
set root [file normalize [file dirname [info script]]]
set hardware [file join $root build lidar_system.xsa]
if {![file isfile $hardware]} {
    error "Generate build/lidar_system.xsa in Vivado first."
}
set workspace [file join $root build vitis]
setws $workspace
app create -name lidar_app -hw $hardware -proc ps7_cortexa9_0 \
    -os standalone -lang C -template {Empty Application(C)}
set sources [file join $root build firmware]
file mkdir $sources
file copy -force [file join $root main.c] [file join $sources main.c]
importsources -name lidar_app -path $sources
app build -name lidar_app

set firmware [glob -nocomplain -types f -directory [file join $workspace lidar_app] */lidar_app.elf]
if {[llength $firmware] == 0} {
    error "Vitis did not produce lidar_app.elf. Check the application build output."
}
puts "ARM executable [join $firmware {, }]"
