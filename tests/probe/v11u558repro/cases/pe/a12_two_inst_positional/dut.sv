module sub(.y(out[3:0]), .z(n), i);
  input i;
  input [1:0] n;
  output [7:0] out;
  assign out = {{6{i}}, n};
endmodule
module top(input logic i, input logic [1:0] n, output logic [3:0] y1, y2);
  sub u1(y1, n, i);
  sub u2(.y(y2), .z(n), .i(i));
endmodule
