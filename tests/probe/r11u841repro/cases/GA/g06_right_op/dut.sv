module top(in, out, inv);
  parameter N = 8;
  input [N-1:0] in;
  input inv;
  output [N-1:0] out;
  xor X[0:N-1] (out, in, inv);
endmodule
