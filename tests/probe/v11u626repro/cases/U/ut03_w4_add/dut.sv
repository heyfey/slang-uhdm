module dut(input logic a, output logic [63:0] o);
  generate if (1) begin : gb
    logic [3:0] q;
    assign q = 1'b1 ? (8'd200 + 8'd100) : 4'd0;
    assign o = 64'(q);
  end endgenerate
endmodule
