// pass 575 grid cell CM/cm_fp_ov (tools/probe/r11u575repro/gen_grid.py)
module sub #(parameter int N = 4)(output int y);
  localparam int L = 4;
  function automatic int f(int x);
    int r;
    r = 0;
    for (int i = 0; i < 8; i = i + N) r = r + x;
    return r;
  endfunction
  assign y = f(2);
endmodule
module dut(output int y);
  sub #(.N(5)) u(y);
endmodule
