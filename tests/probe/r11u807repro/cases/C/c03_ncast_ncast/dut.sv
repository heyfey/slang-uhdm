module dut(output logic [7:0] o);
  localparam int unsigned W = 8;
  localparam int P = 255;
  assign o = 8'(5) + 8'(3);
endmodule
