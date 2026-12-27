package pk;
  parameter Q = 8;
endpackage
module top(in, out, inv);
  parameter N = 8;
  localparam Q = 8;
  input [7:0] in;
  input inv;
  output [7:0] out;
  and A[Q-1:0] (out, in, inv);
endmodule
