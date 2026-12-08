module dut(input logic a, output logic [63:0] o);
  generate if (1) begin : gb
    bit [15:0] q;
    assign q = 1'b1 ? {4'h1, 4'h2} : 16'd0;
    assign o = 64'(q);
  end endgenerate
endmodule
