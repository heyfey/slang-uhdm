package p;
  localparam W = 2;
endpackage
module dut (output logic [3:0] o);
  import p::*;
  localparam S = 3;
  typedef enum logic [3:0] { C = S + p::W, D } e_t;
  assign o = C;
endmodule
