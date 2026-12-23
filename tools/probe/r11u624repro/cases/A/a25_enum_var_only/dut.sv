module top(input logic [1:0] i, output logic [3:0] o);
  typedef enum logic [1:0] { SelA = 2'b00, SelC = 2'b10 } sel_e;
  typedef struct packed { logic [1:0] f; sel_e e; } d_t;
  d_t v;
  assign v = '{f: i, e: SelC};
  assign o = v;
endmodule
