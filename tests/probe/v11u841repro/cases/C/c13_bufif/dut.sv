module top(in, out, inv);
  parameter N = 8;
  input [7:0] in;
  input inv;
  output [7:0] out;
  bufif0 B[N-1:0] (out, in, inv);
endmodule
