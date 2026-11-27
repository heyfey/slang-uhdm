// v11u550 W/wa09_param_width
module dut(output logic [63:0] o, output logic [63:0] o2);
  localparam int W = 64;
  localparam int unsigned BS = 1234;
  localparam bit [63:0] C = W'(BS);
  localparam bit [63:0] D = (W-1)'(BS);
  assign o = C;
  assign o2 = D;
endmodule
