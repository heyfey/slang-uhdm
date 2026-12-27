module top(in, out, inv);
  parameter N = 8;
  parameter logic [3:0] T = 8;
  input [7:0] in;
  input inv;
  output [7:0] out;
  and A[T-1:0] (out, in, inv);
endmodule
