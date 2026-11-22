// § timeLitScaled505 § timeLitModuleUnit505 (r11u505: which scope scales a time literal (module, interface, package, program, class, function, task, generate, macro, include))
`timescale 1ps/1fs
package pk;
  class C;
    time t0 = 1s;
    time t1 = 1ms;
    time t2 = 1us;
    time t3 = 1ns;
    time t4 = 1ps;
    time t5 = 1fs;
    time t6 = 7fs;
    time t7 = 1.5ns;
    time t8 = 2.1ms;
    time t9 = 1_000ns;
    time t10 = 1500ps;
    time t11 = 2500ps;
    time t12 = 0.5ns;
    time t13 = 9200s;
    time t14 = 3.3ps;
  endclass
endpackage
module top;
  import pk::*;
  C c = new;
endmodule
