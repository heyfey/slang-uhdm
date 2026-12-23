package q;
  localparam int P = 5;
endpackage
package t;
  import q::*;
  function int f();
    f = P;
  endfunction
endpackage
module dut (output int a);
  assign a = t::f();
endmodule
