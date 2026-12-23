// pass 575 grid cell CM/cm_rp_pp (tools/probe/r11u575repro/gen_grid.py)
package p;
  localparam int K = 4;
endpackage
module dut #(parameter int N = 4)(output int y);
  localparam int L = 4;
  function automatic int f(int x);
    int r;
    r = 0;
    repeat (p::K) r = r + x;
    return r;
  endfunction
  assign y = f(2);
endmodule
