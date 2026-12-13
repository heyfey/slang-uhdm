package q;
  localparam int P = 5;
endpackage
package t;
  function int f(); f = q::P; endfunction
endpackage
module dut (output logic [7:0] a);
  assign a = t::f();
endmodule
