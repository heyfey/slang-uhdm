// pass 575 grid cell PM/pm_wh_pp (tools/probe/r11u575repro/gen_grid.py)
package p;
  localparam int K = 4;
endpackage
module dut #(parameter int N = 4)(output int y);
  localparam int L = 4;
  function automatic int f(int x);
    int r;
    int k;
    k = 0;
    r = 0;
    while (k < p::K) begin k = k + 1; r = r + x; end
    return r;
  endfunction
  localparam int Q = f(2);
  assign y = 0;
endmodule
