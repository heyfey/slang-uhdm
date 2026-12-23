// § timeLitScaled505 § timeLitModuleUnit505 (r11u505: which scope scales a time literal (module, interface, package, program, class, function, task, generate, macro, include))
package pk;
  timeunit 1ps;
  timeprecision 1fs;
  function automatic time f(int k);
    case (k)
      0: return 1s;
      1: return 1ms;
      2: return 1us;
      3: return 1ns;
      4: return 1ps;
      5: return 1fs;
      6: return 7fs;
      7: return 1.5ns;
      8: return 2.1ms;
      9: return 1_000ns;
      10: return 1500ps;
      11: return 2500ps;
      12: return 0.5ns;
      13: return 9200s;
      14: return 3.3ps;
    endcase
    return 0;
  endfunction
endpackage
module top;
  timeunit 1ns;
  timeprecision 1ns;
  time r;
  initial r = pk::f(1);
endmodule
