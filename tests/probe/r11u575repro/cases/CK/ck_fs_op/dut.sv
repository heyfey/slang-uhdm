// pass 575 grid cell CK/ck_fs_op (tools/probe/r11u575repro/gen_grid.py)
package p;
  localparam int K = 4;
  function automatic int f(int x);
    int r;
    r = 0;
    for (int i = 0; i < K; i++) r = r + x;
    return r;
  endfunction
endpackage
module dut(output int y);
  assign y = p::f(2);
endmodule
