module top(input logic [31:0] x, input logic [7:0] a, output logic o);
  assign o = x[$bits(a[8-1:0])];
endmodule
