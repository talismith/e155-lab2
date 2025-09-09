-L work
-reflib pmi_work
-reflib ovi_ice40up


"C:/Users/natasmith/Desktop/lab2_TS/source/impl_1/top.sv" 
"C:/Users/natasmith/Desktop/lab2_TS/source/impl_1/testbench_top.sv" 
"C:/Users/natasmith/Desktop/lab2_TS/source/impl_1/selectDisplay.sv" 
"C:/Users/natasmith/Desktop/lab2_TS/source/impl_1/testbench_selectDisplay.sv" 
"C:/Users/natasmith/Desktop/lab2_TS/source/impl_1/sevenSegment.sv" 
"C:/Users/natasmith/Desktop/lab2_TS/source/impl_1/testbench_sevenSegment.sv" 
"C:/Users/natasmith/Desktop/lab2_TS/source/impl_1/switchSum.sv" 
"C:/Users/natasmith/Desktop/lab2_TS/source/impl_1/testbench_switchSum.sv" 
-sv
-optionset VOPTDEBUG
+noacc+pmi_work.*
+noacc+ovi_ice40up.*

-vopt.options
  -suppress vopt-7033
-end

-gui
-top testbench_top
-vsim.options
  -suppress vsim-7033,vsim-8630,3009,3389
-end

-do "view wave"
-do "add wave /*"
-do "run 100 ns"
