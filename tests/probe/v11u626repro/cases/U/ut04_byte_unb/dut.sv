module dut(input logic a, output logic [63:0] o);
  generate if (1) begin : gb
    byte q;
    assign q = 1'b1 ? 300 : 0;
    assign o = 64'(q);
  end endgenerate
endmodule
