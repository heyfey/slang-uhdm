// pass 575 grid cell PM/pm_fs_fm (tools/probe/r11u575repro/gen_grid.py)
module dut #(parameter int N = 4)(output int y);
  localparam int L = 4;
  function automatic int f(int x);
    int r;
    r = 0;
    for (int i = 0; i < x + 2; i++) r = r + x;
    return r;
  endfunction
  localparam int Q = f(2);
  assign y = 0;
endmodule
