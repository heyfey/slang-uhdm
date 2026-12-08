module kid(input logic [1:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] f; logic [1:0] e; } p_t;
  localparam p_t PDef = '{f: 2'b01, e: 2'b10};
  p_t ap[4];
  always_comb ap = '{default: PDef};
  assign o = ap[i];
endmodule
module top(input logic [1:0] i, output logic [3:0] o, output logic [3:0] o2);
  kid k(.i(i), .o(o));
  kid k2(.i(i), .o(o2));
endmodule
