module top(in, out, inv);
  parameter N = 8;
  localparam L = N / 2;
  input [7:0] in;
  input inv;
  output [7:0] out;
  and A[L-1:0] (out[3:0], in[3:0], inv);
endmodule
