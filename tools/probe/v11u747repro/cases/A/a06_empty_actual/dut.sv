`define V(n) n``_q
module top(input logic b, output logic y);
  logic _q;
  assign `V() = b;
  assign y = _q;
endmodule
