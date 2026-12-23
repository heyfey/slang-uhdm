package q;
  localparam int P = 5;
endpackage
package t;
  function int f(); f = q::P; endfunction
endpackage
module dut (output longint a);
  assign a = t::f();
endmodule
