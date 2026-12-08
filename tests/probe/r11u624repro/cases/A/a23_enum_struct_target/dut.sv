module top(output logic [3:0] o);
  typedef enum logic [1:0] { SelA = 2'b00, SelC = 2'b10 } sel_e;
  typedef struct packed { logic [1:0] f; sel_e e; } d_t;
  typedef struct packed { d_t a; d_t b; } w_t;
  localparam d_t Def = '{f: 2'b01, e: SelC};
  w_t s;
  always_comb s = '{default: Def};
  assign o = s.a;
endmodule
