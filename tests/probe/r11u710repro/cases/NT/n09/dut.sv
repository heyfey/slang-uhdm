package pk;
  typedef struct packed { logic a; logic [1:0] b; } s_t;
  typedef struct packed { s_t x; logic c; } n_t;
  typedef s_t [1:0] sa_t;
endpackage
module child (input logic [5:0] d, output pk::n_t [1:0] o);
  assign o = {d, 2'b0};
endmodule
module top (input logic [5:0] d, output pk::n_t [1:0] o);
  child u (.d, .o);
endmodule
