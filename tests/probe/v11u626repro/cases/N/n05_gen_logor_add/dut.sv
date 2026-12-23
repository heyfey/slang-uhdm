module dut(output logic [31:0] o);
  if (1) begin : gb
    logic [31:0] q;
    assign q = (8'd0 || 8'd0) + 16'd4;
    assign o = q;
  end
endmodule
