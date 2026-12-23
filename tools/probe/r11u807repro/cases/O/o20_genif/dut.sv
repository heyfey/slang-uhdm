module dut(output logic [7:0] o);
  if (1) begin : g
    assign o = 8'b11111111 + 8'b00000001;
  end
endmodule
