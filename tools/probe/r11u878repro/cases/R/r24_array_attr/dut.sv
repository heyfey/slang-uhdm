module e(input i, output o, input r);
  assign o = i ^ r;
endmodule
module top(input [1:0] k0, output [1:0] k1);
  e a1 [1:0] ((* keep *) k0, k1, 1'b1);
endmodule
