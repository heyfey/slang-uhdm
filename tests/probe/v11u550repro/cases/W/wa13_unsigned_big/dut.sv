// v11u550 W/wa13_unsigned_big
module dut(output logic [63:0] o);
  localparam bit [63:0] A = 64'h8000_0000_0000_0001;
  localparam bit [63:0] C = 64'(A);
  localparam bit [63:0] D = 72'(A);
  assign o = C ^ D;
endmodule
