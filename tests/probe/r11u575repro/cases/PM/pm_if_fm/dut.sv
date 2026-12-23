// pass 575 grid cell PM/pm_if_fm (tools/probe/r11u575repro/gen_grid.py)
module dut #(parameter int N = 4)(output int y);
  localparam int L = 4;
  function automatic int f(int x);
    int r;
    r = 0;
    if (x + 2 > 2) r = 5; else r = 6;
    return r;
  endfunction
  localparam int Q = f(2);
  assign y = 0;
endmodule
