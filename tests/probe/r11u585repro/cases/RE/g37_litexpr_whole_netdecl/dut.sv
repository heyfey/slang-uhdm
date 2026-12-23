module dut (output logic [7:0] o);
  wire [7:0] w = 1.5 * 2.0;
  assign o = w;
endmodule
