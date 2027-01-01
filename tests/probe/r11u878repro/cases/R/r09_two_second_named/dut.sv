module e(input [3:0] i, output [3:0] o, input [7:0] r);
  assign o = i ^ r[3:0];
endmodule
module top(input [3:0] k0, output [3:0] k1, output [3:0] k2);
  e a1 (k0, k1, 8'h1),
    a2 (.i(k1), .o(k2), .r(8'h2));
endmodule
