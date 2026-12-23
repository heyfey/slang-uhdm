module dut(output logic [7:0] o);
  logic [7:0] r;
  if (1) begin : gb
    assign r = 8'd2 && 8'd3;
  end
  assign o = r;
endmodule
