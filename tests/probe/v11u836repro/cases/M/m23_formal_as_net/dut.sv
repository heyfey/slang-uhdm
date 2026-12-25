`define I(N) sub u_``N (.a(N), .y(y_``N));
module sub(input logic a, output logic y);
  assign y = a;
endmodule
module top(input logic p, q, output logic y_p, y_q);
  `I(p)
  `I(q)
endmodule
