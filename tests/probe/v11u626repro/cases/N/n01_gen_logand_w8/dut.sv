module dut(output logic [7:0] o);
  if (1) begin : gb
    logic [7:0] q;
    assign q = 8'd2 && 8'd0;
    assign o = q;
  end
endmodule
