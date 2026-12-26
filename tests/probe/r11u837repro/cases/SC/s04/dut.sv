module top(input logic [3:0] x, output logic [31:0] o, output logic [3:0] w);
  assign o = $isunknown(4'b000x);
  assign w = x;
endmodule
