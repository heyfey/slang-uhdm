package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; #(parameter int L = W - 1) (output logic [9:0] o);
  assign o = L;
endmodule
