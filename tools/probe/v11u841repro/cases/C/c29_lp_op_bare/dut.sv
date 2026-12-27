module top(in, out, inv);
  parameter N = 8;
  localparam L = 8 - 1;
  input [7:0] in;
  input inv;
  output [7:0] out;
  and A[L:0] (out, in, inv);
endmodule
