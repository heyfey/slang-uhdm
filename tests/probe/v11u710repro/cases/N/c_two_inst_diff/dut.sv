package pk;
  typedef struct packed { logic a; logic [1:0] b; } s_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
endpackage
module child #(parameter int N = 2) (input logic [3*N-1:0] d, output pk::s_t [N-1:0] o);
  assign o = d;
endmodule
module top (input logic [5:0] d, output pk::s_t [1:0] o, output pk::s_t [2:0] p);
  child u (.d, .o);
  child #(.N(3)) v (.d({d, 3'b0}), .o(p));
endmodule
