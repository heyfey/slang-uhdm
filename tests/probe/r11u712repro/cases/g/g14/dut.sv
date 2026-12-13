package q;
  localparam int P = 5;
endpackage
package t;
  function int f();
    int x;
    x = q::P;
    f = x;
  endfunction
endpackage
module dut (output int a);
  assign a = t::f();
endmodule
