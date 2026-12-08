module dut(output logic [7:0] o);
  logic [7:0] r, s;
  if (1) begin : gb
    assign r = 1'b1 ? 4'hC : 8'd0;
    assign s = 1'b0 ? 4'hC : 8'o7;
  end
  assign o = r ^ s;
endmodule
