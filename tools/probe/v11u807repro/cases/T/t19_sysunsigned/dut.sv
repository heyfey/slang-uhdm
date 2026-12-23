module dut(output logic [7:0] o);
  assign o = $unsigned(8'b11111111) + 8'b00000001;
endmodule
