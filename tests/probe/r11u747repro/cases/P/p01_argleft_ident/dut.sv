`define V(n) n``_q
module top(input logic b, output logic y);
  logic a_q;
  assign `V(a) = b;
  assign y = a_q;
endmodule
