`define I(N) sub \u_``N (.a(N), .y());
module sub(input logic a, output logic y);
  assign y = a;
endmodule
module top(input logic p);
  `I(p)
endmodule
