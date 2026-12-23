module dut #(parameter int K = 100) (input logic a, output logic [31:0] o);
  localparam int L = 100;
  generate if (1) begin : gb
    logic [31:0] q;
    assign q = 1'b1 ? signed'(8'd5) : 32'd0;
    assign o = q;
  end endgenerate
endmodule
