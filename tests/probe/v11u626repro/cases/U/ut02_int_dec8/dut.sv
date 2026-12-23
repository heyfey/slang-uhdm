module dut(input logic a, output logic [63:0] o);
  generate if (1) begin : gb
    int q;
    assign q = 1'b1 ? 8'd5 : 8'd0;
    assign o = 64'(q);
  end endgenerate
endmodule
