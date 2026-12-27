module g #(parameter N = 3) (in, out, inv);
  input [N:0] in;
  input inv;
  output [N:0] out;
  xor X[N:0] (out, in, inv);
endmodule

module top(input [7:0] in, input inv, output [7:0] out);
  g #(.N(7)) u(in, out, inv);
endmodule
