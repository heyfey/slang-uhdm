// pass 575 grid cell CM/cm_dw_lp (tools/probe/r11u575repro/gen_grid.py)
module dut #(parameter int N = 4)(output int y);
  localparam int L = 4;
  function automatic int f(int x);
    int r;
    int k;
    k = 0;
    r = 0;
    do begin k = k + 1; r = r + x; end while (k < L);
    return r;
  endfunction
  assign y = f(2);
endmodule
