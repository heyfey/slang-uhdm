// pass 575 grid cell PK/pk_fp_xp (tools/probe/r11u575repro/gen_grid.py)
package q;
  localparam int K2 = 4;
endpackage
package p;
  localparam int K = 4;
  function automatic int f(int x);
    int r;
    r = 0;
    for (int i = 0; i < 8; i = i + q::K2) r = r + x;
    return r;
  endfunction
endpackage
module dut(output int y);
  localparam int Q = p::f(2);
  assign y = 0;
endmodule
