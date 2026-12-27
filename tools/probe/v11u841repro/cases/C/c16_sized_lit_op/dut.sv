module top(in, out, inv);
  parameter N = 8;
  input [7:0] in;
  input inv;
  output [7:0] out;
  and A[4'd7:0] (out, in, inv);
endmodule
