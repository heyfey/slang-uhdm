// v11u550 W/wa02_allones32_to64
module dut(output logic [63:0] o, output logic [63:0] o2);
  localparam bit [31:0] A = 32'hFFFF_FFFF;
  localparam bit [63:0] C = 64'(A);
  localparam bit [63:0] D = 64'(64'hFFFF_FFFF_FFFF_FFFF);
  assign o = C;
  assign o2 = D;
endmodule
