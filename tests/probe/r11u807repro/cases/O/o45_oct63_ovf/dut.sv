module dut(output logic [63:0] o);
  assign o = 63'o777777777777777777777 + 63'o000000000000000000001;
endmodule
