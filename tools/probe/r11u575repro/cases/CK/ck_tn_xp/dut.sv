// pass 575 grid cell CK/ck_tn_xp (tools/probe/r11u575repro/gen_grid.py)
package q;
  localparam int K2 = 4;
endpackage
package p;
  localparam int K = 4;
  function automatic int f(int x);
    int r;
    r = 0;
    r = (q::K2 > 2) ? 5 : 6;
    return r;
  endfunction
endpackage
module dut(output int y);
  assign y = p::f(2);
endmodule
