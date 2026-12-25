`define MK(NAME, SIG) mod \inst_``NAME (.sig(SIG));
module mod(input logic sig);
endmodule
module top(input logic s1, input logic s2);
  `MK(A, s1)
  `MK(B, s2)
endmodule
