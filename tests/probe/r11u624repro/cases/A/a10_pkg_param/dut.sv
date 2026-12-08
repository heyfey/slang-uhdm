package q; typedef struct packed { logic [1:0] f; logic [1:0] e; } p_t;
  localparam p_t PDef = '{f: 2'b01, e: 2'b10}; endpackage
module top(input logic [1:0] i, output logic [3:0] o);
  q::p_t ap[4];
  always_comb ap = '{default: q::PDef};
  assign o = ap[i];
endmodule
