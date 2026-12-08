module dut(output logic [7:0] o);
  if (1) begin : gb
    assign o = 1'b1 ? 8'd5 : 8'd6;
  end
endmodule
