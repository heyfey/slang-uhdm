package pk;
  typedef struct packed { logic a; logic [1:0] b; } s_t;
endpackage
module child (input logic [5:0] d, output pk::s_t [1:0] o);
  pk::s_t [1:0] q;
  assign q = d;
  assign o = q;
endmodule
module top (input logic [5:0] d, output pk::s_t [1:0] o, output pk::s_t [1:0] o2);
  child u (.d, .o);
  child u2 (.d, .o(o2));
endmodule
