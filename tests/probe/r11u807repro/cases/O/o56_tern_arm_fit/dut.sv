module dut(output logic [7:0] o);
  assign o = 1'b1 ? (8'b11111110 + 8'b00000001) : 8'b00000000;
endmodule
