module m(input [3:0] a, output [3:0] q);
  reg [3:0] q;
  always @* q = a;
endmodule
module top(input [3:0] i, output [3:0] o1, output [3:0] o2);
  m u1(.a(i), .q(o1));
  m u2(.a(~i), .q(o2));
endmodule
