package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; (output logic [9:0] o);
  typedef enum logic [W-1:0] { A = 1, B = 2 } e_t;
  e_t x;
  assign x = A;
  assign o = x;
endmodule
