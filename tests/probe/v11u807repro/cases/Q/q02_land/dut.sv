module dut(output logic [0:0] o);
  assign o = (8'b11111111 + 8'b00000001) && 1'b1;
endmodule
