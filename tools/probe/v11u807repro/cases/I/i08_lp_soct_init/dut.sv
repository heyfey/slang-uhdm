module dut(output logic [7:0] o);
  localparam logic signed [7:0] a = 8'so377;
  localparam p = a + 8'o001;
  assign o = a + 8'o001;
endmodule
