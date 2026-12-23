package q;
  localparam int unsigned P = 5;
endpackage
package t;
  function int unsigned f(); f = q::P; endfunction
endpackage
module dut (output int unsigned a);
  assign a = t::f();
endmodule
