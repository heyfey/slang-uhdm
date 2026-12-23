// pass 575 grid cell PM/pm_tn_fm (tools/probe/r11u575repro/gen_grid.py)
module dut #(parameter int N = 4)(output int y);
  localparam int L = 4;
  function automatic int f(int x);
    int r;
    r = 0;
    r = (x + 2 > 2) ? 5 : 6;
    return r;
  endfunction
  localparam int Q = f(2);
  assign y = 0;
endmodule
