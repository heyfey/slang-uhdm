package a;
  localparam int C = 5;
endpackage
package b;
  function int f();
    f = a::C;
  endfunction
endpackage
module dut (output int o);
  assign o = b::f();
endmodule
