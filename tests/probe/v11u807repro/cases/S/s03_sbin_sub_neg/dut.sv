module dut(output logic [7:0] o);
  assign o = 8'sb00000001 - 8'sb11111111;
endmodule
