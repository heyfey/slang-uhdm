`define V(n) n``_qq
module top(input logic b, output logic y);
  logic a_qq;
  assign `V(a) = b;
  assign y = a_qq;
endmodule
