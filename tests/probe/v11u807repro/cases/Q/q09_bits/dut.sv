module dut(output logic [31:0] o);
  assign o = $bits(8'b11111111 + 8'b00000001);
endmodule
