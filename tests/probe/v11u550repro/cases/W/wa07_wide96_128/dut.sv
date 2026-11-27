// v11u550 W/wa07_wide96_128
module dut(output logic [127:0] o, output logic [95:0] o2);
  localparam int unsigned BS = 77;
  localparam bit [127:0] C = 128'(BS + 1);
  localparam bit [95:0] D = 96'(BS);
  assign o = C;
  assign o2 = D;
endmodule
