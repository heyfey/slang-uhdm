package q;
  localparam int P = 5;
endpackage
package t;
  function int f(); f = q::P; endfunction
endpackage
module dut (output int a);
  function int g(); g = t::f(); endfunction
  assign a = g();
endmodule
