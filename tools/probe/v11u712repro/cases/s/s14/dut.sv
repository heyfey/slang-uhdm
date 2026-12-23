package q;
  localparam int P = 5;
endpackage
package t;
  function int f(); f = q::P; endfunction
endpackage
module dut (output int a [1]);
  assign a[0] = t::f();
endmodule
