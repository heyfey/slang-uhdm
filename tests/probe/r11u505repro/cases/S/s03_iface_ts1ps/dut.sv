// § timeLitScaled505 § timeLitModuleUnit505 (r11u505: which scope scales a time literal (module, interface, package, program, class, function, task, generate, macro, include))
`timescale 1ps/1fs
interface ifc;
  logic a;
  initial begin
    if ($time > 1s) a = 1'b0;
    if ($time > 1ms) a = 1'b1;
    if ($time > 1us) a = 1'b0;
    if ($time > 1ns) a = 1'b1;
    if ($time > 1ps) a = 1'b0;
    if ($time > 1fs) a = 1'b1;
    if ($time > 7fs) a = 1'b0;
    if ($time > 1.5ns) a = 1'b1;
    if ($time > 2.1ms) a = 1'b0;
    if ($time > 1_000ns) a = 1'b1;
    if ($time > 1500ps) a = 1'b0;
    if ($time > 2500ps) a = 1'b1;
    if ($time > 0.5ns) a = 1'b0;
    if ($time > 9200s) a = 1'b1;
    if ($time > 3.3ps) a = 1'b0;
  end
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
endinterface
module top;
  ifc i();
endmodule
