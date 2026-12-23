module dut(output logic [7:0] o);
  if (1) begin : gb
    logic [7:0] q, r;
    assign q = 1'b1 ? (8'd2 + 8'd3) : 8'd6;
    assign r = 1'b1 ? (8'd2 + 8'd3) : 8'd6;
  end
endmodule
