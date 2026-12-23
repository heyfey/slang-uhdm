module dut(output logic [7:0] o);
  logic [7:0] r;
  if (1) begin : gb
    assign r = 1'b1 ? 8'd5 : 8'd0;
  end
  assign o = r;
endmodule
