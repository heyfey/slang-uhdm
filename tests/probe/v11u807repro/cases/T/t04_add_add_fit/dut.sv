module dut(output logic [7:0] o);
  assign o = (8'b10000000 + 8'b01000000) + 8'b00111111;
endmodule
