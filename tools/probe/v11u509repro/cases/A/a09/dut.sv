program prg (input [1:0] a, output [1:0] o);
generate
  assign o = a;
endgenerate
endprogram
module dut (input [1:0] a, output [1:0] o);
generate
endgenerate
  assign o = a;
endmodule
module top; endmodule
