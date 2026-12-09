package a;
  localparam int C = 5;
endpackage
package b;
  localparam int C = 5;
  function int f();
    f = C;
  endfunction
endpackage
module dut (output int o);
  assign o = 0;
endmodule
