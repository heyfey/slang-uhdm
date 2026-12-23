module dut(output logic [7:0] o, output logic [7:0] p);
  assign o = 8'b11111111 + 8'b00000001;
  assign p = 8'b11111110 + 8'b00000001;
endmodule
