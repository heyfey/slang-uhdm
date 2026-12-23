package p;
  parameter int unsigned ZB = 6;
  parameter int unsigned RB = 22;
endpackage
module dut import p::*; (input logic a, input logic [31:0] w, output logic [31:0] y);
  if (1) begin : g
    assign y = {a, w[ZB +: RB]};
  end
endmodule
