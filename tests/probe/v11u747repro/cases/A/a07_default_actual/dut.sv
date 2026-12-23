`define V(n=a) n``_q
module top(input logic b, output logic y);
  logic a_q;
  assign `V() = b;
  assign y = a_q;
endmodule
