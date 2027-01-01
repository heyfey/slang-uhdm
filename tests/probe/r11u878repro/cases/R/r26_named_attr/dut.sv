module e(input [3:0] i, output [3:0] o, input [7:0] r);
  assign o = i ^ r[3:0];
endmodule
module top(input [3:0] k0, output [3:0] k1);
  e a1 ((* keep *) .i(k0), .o(k1), .r(8'h1));
endmodule
