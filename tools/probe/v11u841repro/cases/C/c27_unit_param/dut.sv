parameter UQ = 8;
module top(in, out, inv);
  parameter N = 8;
  input [7:0] in;
  input inv;
  output [7:0] out;
  and A[UQ-1:0] (out, in, inv);
endmodule
