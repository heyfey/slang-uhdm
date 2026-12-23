module dut #(parameter int K = 100) (input logic a, output logic [31:0] o);
  localparam int L = 100;
  generate if (1) begin : gb
    logic [31:0] q;
    assign q = (2 > 1) ? 8'hA5 : 8'h00;
    assign o = q;
  end endgenerate
endmodule
