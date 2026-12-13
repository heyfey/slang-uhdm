package q;
  localparam int P = 5;
endpackage
package t;
  function int f(input bit c); f = c ? q::P : 0; endfunction
endpackage
module dut (input bit c, output int a);
  assign a = t::f(c);
endmodule
