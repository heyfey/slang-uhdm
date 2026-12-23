module dut(output logic [7:0] o);
  if (1) begin : gb
    assign o = 1'b1 ? 4'hC : 8'd0;
  end
endmodule
