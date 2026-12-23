module top(input logic [1:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] f; logic [1:0] e; } p_t;
  localparam p_t PDef = '{f: 2'b01, e: 2'b10};
  p_t a2[2][2];
  always_comb begin a2[0] = '{default: PDef}; a2[1] = '{default: PDef}; end
  assign o = a2[i[1]][i[0]];
endmodule
