module dut(output logic [7:0] o);
  assign o = {4'b1111, 4'b1110} + 8'b00000001;
endmodule
