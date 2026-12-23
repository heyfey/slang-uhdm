// pass 575 grid cell PK/pk_dw_xp (tools/probe/r11u575repro/gen_grid.py)
package q;
  localparam int K2 = 4;
endpackage
package p;
  localparam int K = 4;
  function automatic int f(int x);
    int r;
    int k;
    k = 0;
    r = 0;
    do begin k = k + 1; r = r + x; end while (k < q::K2);
    return r;
  endfunction
endpackage
module dut(output int y);
  localparam int Q = p::f(2);
  assign y = 0;
endmodule
