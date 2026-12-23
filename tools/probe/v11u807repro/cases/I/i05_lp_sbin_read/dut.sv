module dut(output logic [7:0] o);
  localparam a = 2'sb11;
  assign o = a + 2'b01;
endmodule
