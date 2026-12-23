package pk;
  typedef struct packed { logic a; logic [1:0] b; } s_t;
endpackage
module child import pk::*; (input logic [5:0] d, output s_t [1:0] o);
  s_t [1:0] q;
  assign q = d;
  assign o = q;
endmodule
module top (input logic [5:0] d, output pk::s_t [1:0] o);
  child u (.d, .o);
endmodule
