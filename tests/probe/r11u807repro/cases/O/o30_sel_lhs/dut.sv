module dut(output logic [15:0] o);
  assign o[7:0] = 8'b11111111 + 8'b00000001;
  assign o[15:8] = 8'b00000000;
endmodule
