module top(in, out, inv);
  parameter N = 8;
  input [7:0] in;
  input inv;
  output [7:0] out;
  nand A[0:N-1] (out, in, inv);
endmodule
