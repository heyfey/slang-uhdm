module top(in, out, inv);
  parameter N = 8;
  parameter M = 0;
  input [7:0] in;
  input inv;
  output [7:0] out;
  and A[N-1:M] (out, in, inv);
endmodule
