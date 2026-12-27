module top(in, out, inv);
  parameter N = 8;
  input [7:0] in;
  input inv;
  output [7:0] out;
  xnor A[N > 4 ? 7 : 3:0] (out, in, inv);
endmodule
