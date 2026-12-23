module dut(output logic [7:0] o);
  assign o = 8'(8'b00000001 + 8'b00000001) + 8'b11111101;
endmodule
