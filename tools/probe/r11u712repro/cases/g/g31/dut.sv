package q;
  localparam int P = 5;
endpackage
package t;
  import q::*;
  localparam int R = 5;
  function int f();
    f = P;
  endfunction
endpackage
module dut (output int a);
  assign a = t::f();
endmodule
