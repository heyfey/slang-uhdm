package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; (output logic [9:0] o);
  localparam int L = W - 1;
  assign o = L;
endmodule
