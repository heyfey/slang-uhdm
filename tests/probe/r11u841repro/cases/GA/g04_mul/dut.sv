module top(in, out, inv);
  parameter N = 4;
  input [N*2-1:0] in;
  input inv;
  output [N*2-1:0] out;
  xor X[N*2-1:0] (out, in, inv);
endmodule
