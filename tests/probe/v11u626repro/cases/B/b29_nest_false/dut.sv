package pk;
  parameter bit PB = 1;
endpackage
module dut(input logic a, output logic [63:0] o);
  localparam bit LB = 1;
  logic [7:0] r;
  generate if (1) begin : gb
    assign r = 1'b0 ? 8'd3 : (1'b1 ? 8'h4 : 8'd5);
  end endgenerate
  assign o = 64'(r);
endmodule
