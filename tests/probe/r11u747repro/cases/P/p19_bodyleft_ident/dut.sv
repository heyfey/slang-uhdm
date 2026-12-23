`define V(n) a_``n
module top(input logic b, output logic y);
  logic a_q;
  assign `V(q) = b;
  assign y = a_q;
endmodule
