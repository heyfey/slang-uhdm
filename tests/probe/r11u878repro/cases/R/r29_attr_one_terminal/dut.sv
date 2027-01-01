module e(input [3:0] i);
endmodule
module top(input [3:0] k0);
  e a1 ((* keep *) k0);
endmodule
