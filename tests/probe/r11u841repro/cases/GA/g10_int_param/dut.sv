module top(in, out, inv);
  parameter int N = 7;
  input [N:0] in;
  input inv;
  output [N:0] out;
  xor X[N:0] (out, in, inv);
endmodule
