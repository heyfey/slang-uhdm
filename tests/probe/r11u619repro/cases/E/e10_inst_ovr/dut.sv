package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module child #(parameter int K = 1) (output logic [9:0] o);
  assign o = K;
endmodule
module dut import p::*; (output logic [9:0] o);
  child #(.K(W - 1)) c (.o(o));
endmodule
