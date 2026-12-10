package cfgp;
  typedef struct packed {
    logic [3:0] lo;
    logic [7:0] hi;
  } k_t;
  localparam k_t DFLT = '{lo: 4'h2, hi: 8'd9};
endpackage
module top_m import cfgp::*; #(parameter k_t KP = DFLT) (output logic z);
  logic [KP.hi:KP.lo] q;
  assign q = 0;
  assign z = q[3];
endmodule
