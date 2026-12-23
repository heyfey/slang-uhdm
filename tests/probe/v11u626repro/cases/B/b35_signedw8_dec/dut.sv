package pk;
  parameter bit PB = 1;
endpackage
module dut(input logic a, output logic [63:0] o);
  localparam bit LB = 1;
  logic signed [7:0] r;
  generate if (1) begin : gb
    assign r = 1'b1 ? 8'd200 : 8'd0;
  end endgenerate
  assign o = 64'(r);
endmodule
