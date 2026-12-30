module m(input [3:0] a, output [3:0] y);
  wire [3:0] a;
  assign y = a;
endmodule
module top(input [3:0] i, output [3:0] o, output [3:0] p);
  m u(.a(i), .y(o));
  assign p = u.a;
endmodule
