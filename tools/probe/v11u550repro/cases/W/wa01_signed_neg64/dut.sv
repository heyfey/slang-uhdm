// v11u550 W/wa01_signed_neg64
module dut(output logic [63:0] o);
  localparam int N = -5;
  localparam bit [63:0] C = 64'(N);
  assign o = C;
endmodule
