// pass 575 grid cell CM/cm_fp_lp (tools/probe/r11u575repro/gen_grid.py)
module dut #(parameter int N = 4)(output int y);
  localparam int L = 4;
  function automatic int f(int x);
    int r;
    r = 0;
    for (int i = 0; i < 8; i = i + L) r = r + x;
    return r;
  endfunction
  assign y = f(2);
endmodule
