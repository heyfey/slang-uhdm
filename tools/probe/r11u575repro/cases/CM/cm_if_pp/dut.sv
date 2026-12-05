// pass 575 grid cell CM/cm_if_pp (tools/probe/r11u575repro/gen_grid.py)
package p;
  localparam int K = 4;
endpackage
module dut #(parameter int N = 4)(output int y);
  localparam int L = 4;
  function automatic int f(int x);
    int r;
    r = 0;
    if (p::K > 2) r = 5; else r = 6;
    return r;
  endfunction
  assign y = f(2);
endmodule
