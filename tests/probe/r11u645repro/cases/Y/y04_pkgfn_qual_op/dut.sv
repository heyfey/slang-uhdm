package a;
  localparam int C = 5;
endpackage
package b;
  function int f();
    f = a::C + 1;
  endfunction
endpackage
module dut (output int o);
  assign o = 0;
endmodule
