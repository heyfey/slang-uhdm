module sub(.a(b), .y(out[2:1]), i);
  input [1:0] b;
  input i;
  output [3:0] out;
  assign out = {b, i, i};
endmodule
module top(input logic [1:0] a, input logic i, output logic [1:0] y);
  sub u(.*);
endmodule
