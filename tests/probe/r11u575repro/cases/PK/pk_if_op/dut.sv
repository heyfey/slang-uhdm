// pass 575 grid cell PK/pk_if_op (tools/probe/r11u575repro/gen_grid.py)
package p;
  localparam int K = 4;
  function automatic int f(int x);
    int r;
    r = 0;
    if (K > 2) r = 5; else r = 6;
    return r;
  endfunction
endpackage
module dut(output int y);
  localparam int Q = p::f(2);
  assign y = 0;
endmodule
