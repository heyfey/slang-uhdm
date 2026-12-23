package p;
  typedef enum logic [1:0] {A0, A1, A2} e_t;
  typedef struct packed { e_t e; logic [5:0] v; } s_t;
  localparam s_t P = '{e: A2, v: 6'd3};
endpackage
module top(output logic [5:0] o);
  assign o = p::P.v;
endmodule
