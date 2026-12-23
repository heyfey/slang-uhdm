package pk;
  parameter bit PB = 1;
endpackage
module dut(input logic a, output logic [63:0] o);
  localparam bit LB = 1;
  logic [7:0] r;
  generate if (1) begin : gb
    assign r = (3 > 2) ? 8'd5 : 8'd0;
  end endgenerate
  assign o = 64'(r);
endmodule
