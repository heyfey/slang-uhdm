package q;
  localparam int P = 5;
endpackage
package t;
  function int f();
    f = q::P;
  endfunction
endpackage
package u;
  import t::*;
  localparam int K = 1;
endpackage
module dut (output int a);
  assign a = u::K;
endmodule
