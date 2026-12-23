package cfg;
  typedef struct packed { logic [5:0] lo; logic [5:0] hi; } c_t;
  localparam c_t CF = '{lo: 6'h2a, hi: 6'h15};
endpackage
module top import cfg::*; (output logic [2:0] q);
  assign q = CF.lo[2:0];
endmodule
