// pass 575 grid cell PM/pm_rp_fm (tools/probe/r11u575repro/gen_grid.py)
module dut #(parameter int N = 4)(output int y);
  localparam int L = 4;
  function automatic int f(int x);
    int r;
    r = 0;
    repeat (x + 2) r = r + x;
    return r;
  endfunction
  localparam int Q = f(2);
  assign y = 0;
endmodule
