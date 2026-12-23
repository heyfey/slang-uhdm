module dut(output logic [7:0] o);
  always_comb o = 8'b11111111 + 8'b00000001;
endmodule
