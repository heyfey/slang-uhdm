module g #(parameter N = 7) (in, out, inv);
  input [N:0] in;
  input inv;
  output [N:0] out;
  xor X[N:0] (out, in, inv);
endmodule

module top(input [7:0] in, input inv, output [7:0] out);
  g u(in, out, inv);
endmodule
