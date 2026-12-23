module dut(output logic [7:0] o);
  assign o = 8'(255) + 8'b00000001;
endmodule
