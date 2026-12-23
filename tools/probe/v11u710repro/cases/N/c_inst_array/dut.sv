package pk;
  typedef struct packed { logic a; logic [1:0] b; } s_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
endpackage
module child (input logic [5:0] d, output pk::s_t [1:0] o);
  assign o = d;
endmodule
module top (input logic [5:0] d, output pk::s_t [1:0] o [2]);
  child u [1:0] (.d(d), .o(o));
endmodule
