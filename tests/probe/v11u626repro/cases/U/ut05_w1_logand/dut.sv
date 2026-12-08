module dut(input logic a, output logic [63:0] o);
  generate if (1) begin : gb
    logic q;
    assign q = 1'b1 ? (8'd2 && 8'd3) : 1'b0;
    assign o = 64'(q);
  end endgenerate
endmodule
