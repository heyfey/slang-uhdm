// v11u550 W/wa03_chain_narrow_wide
module dut(output logic [63:0] o1, output logic [63:0] o2, output logic [63:0] o3);
  localparam int unsigned BS = 300;
  localparam bit [63:0] C1 = 8'(64'(BS));
  localparam bit [63:0] C2 = 64'(8'(BS));
  localparam bit [63:0] C3 = 64'(64'(BS));
  assign o1 = C1;
  assign o2 = C2;
  assign o3 = C3;
endmodule
