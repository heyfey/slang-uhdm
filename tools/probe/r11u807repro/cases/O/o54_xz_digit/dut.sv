module dut(output logic [7:0] o);
  assign o = 8'b1111111x + 8'b00000001;
endmodule
