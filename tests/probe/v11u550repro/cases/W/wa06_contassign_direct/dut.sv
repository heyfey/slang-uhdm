// v11u550 W/wa06_contassign_direct
module dut(output logic [63:0] o, output logic [7:0] o8);
  localparam int unsigned BS = 512;
  assign o = 64'(BS);
  assign o8 = 8'(BS);
endmodule
