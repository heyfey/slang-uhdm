`define G if (1) begin : g assign y = a; end
module top(input logic a, output logic y);
  `G
endmodule
