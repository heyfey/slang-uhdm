module dut(output logic [7:0] o);
  localparam logic [15:0] a = 8'b11111111;
  localparam p = a + 8'b00000001;
  assign o = p + 8'b00000000;
endmodule
