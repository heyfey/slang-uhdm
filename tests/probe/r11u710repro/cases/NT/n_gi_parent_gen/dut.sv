package pk;
  typedef struct packed { logic a; logic [1:0] b; } s_t;
endpackage
module child (input logic [5:0] d, output pk::s_t [1:0] o);
  pk::s_t [1:0] q;
  assign q = d;
  assign o = q;
endmodule
module top #(parameter int E = 1) (input logic [5:0] d, output pk::s_t [1:0] o);
  if (E > 0) begin : g
    child u (.d, .o);
  end
endmodule
