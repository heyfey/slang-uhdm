module dut(output logic [63:0] o);
  assign o = 64'o1777777777777777777777 + 64'o0000000000000000000001;
endmodule
