// pass 575 grid cell PM/pm_tn_pp (tools/probe/r11u575repro/gen_grid.py)
package p;
  localparam int K = 4;
endpackage
module dut #(parameter int N = 4)(output int y);
  localparam int L = 4;
  function automatic int f(int x);
    int r;
    r = 0;
    r = (p::K > 2) ? 5 : 6;
    return r;
  endfunction
  localparam int Q = f(2);
  assign y = 0;
endmodule
