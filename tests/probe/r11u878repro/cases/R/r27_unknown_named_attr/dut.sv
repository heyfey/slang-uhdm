module top(input [3:0] k0, output [3:0] k1);
  foo a1 ((* keep *) .i(k0), .o(k1), .r(8'h1));
endmodule
