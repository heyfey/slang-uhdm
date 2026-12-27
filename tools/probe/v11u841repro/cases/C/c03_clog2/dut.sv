module top(in, out, inv);
  parameter N = 8;
  input [7:0] in;
  input inv;
  output [7:0] out;
  or A[$clog2(N):0] (out[3:0], in[3:0], inv);
endmodule
