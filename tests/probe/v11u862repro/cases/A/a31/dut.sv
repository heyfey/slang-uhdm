module m(input [3:0] a, output [3:0] y);
  wire [3:0] a;
  assign y = a;
endmodule
module n(input [3:0] a, output [3:0] y);
  assign y = ~a;
endmodule
module top(input [3:0] i, output [3:0] o1, output [3:0] o2);
  m u1(.a(i), .y(o1));
  n u2(.a(i), .y(o2));
endmodule
