package pk;
  typedef struct packed { logic a; logic [1:0] b; } s_t;
endpackage
typedef struct packed { logic a; logic [1:0] b; } u_t;
module child (input logic [5:0] d, output u_t [1:0] o);
  assign o = d;
endmodule
module top (input logic [5:0] d, output u_t [1:0] o);
  child u (.d, .o);
endmodule
