module dut(output logic [7:0] o);
  localparam a = 2'sb11;
  localparam p = a + 2'b01;
  assign o = p;
endmodule
