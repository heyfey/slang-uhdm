module dut(output logic [7:0] o);
  assign o = 1'b1 ? (8'b11111111 + 8'b00000001) : 8'b00000000;
endmodule
