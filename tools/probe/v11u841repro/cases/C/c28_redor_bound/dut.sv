module top(in, out, inv);
  parameter N = 8;
  input [7:0] in;
  input inv;
  output [7:0] out;
  and A[N-1:|N] (out[7:1], in[7:1], inv);
endmodule
