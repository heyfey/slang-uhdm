package a;
  localparam int C = 5;
endpackage
package b;
  localparam int D = a::C;
endpackage
module dut (output int o);
  assign o = b::D + 1;
endmodule
