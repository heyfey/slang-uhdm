package p;
  localparam S = 2;
endpackage
module dut (output logic [3:0] o);
  import p::*;
  typedef enum logic [3:0] { C = S, D } e_t;
  assign o = C;
endmodule
