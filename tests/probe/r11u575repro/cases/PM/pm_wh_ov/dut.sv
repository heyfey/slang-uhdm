// pass 575 grid cell PM/pm_wh_ov (tools/probe/r11u575repro/gen_grid.py)
module sub #(parameter int N = 4)(output int y);
  localparam int L = 4;
  function automatic int f(int x);
    int r;
    int k;
    k = 0;
    r = 0;
    while (k < N) begin k = k + 1; r = r + x; end
    return r;
  endfunction
  localparam int Q = f(2);
  assign y = 0;
endmodule
module dut(output int y);
  sub #(.N(5)) u(y);
endmodule
